# MARS

import sys
sys.path.append("/home/kt22/")

import skimage.transform
import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim
import numpy as np
import random
import torch
import h5py


def set_random_seed(seed, deterministic=False):
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)
    torch.backends.cudnn.benchmark = True
    torch.backends.cudnn.enabled = True
    if deterministic:
        torch.backends.cudnn.deterministic = True

from einops import rearrange
import numpy as np
from SpectraF import _build_spectralF
from SpectraF.utils.spectral_process_utils import read_img, write_img
from scipy.io import loadmat,savemat
import time
from mmengine.optim import build_optim_wrapper
from func import SAD_loss,plotEndmembersAndGT,alter_MSE
from func import whole_get_train_and_test_data,get_train_patch_seed_i
import torchvision.transforms as transform
from scipy import io as sio
import scipy as sp
import scipy.linalg as splin

device = 'cuda:4'#cuda编号

class Segmenter(torch.nn.Module):
    def __init__(self,num_em,channels):
        super(Segmenter, self).__init__()
        embed_dim=768
        NUM_TOKENS=64
        # logging.info(num_em)
        # num_em=4
        scale=1
        self.conv_features1 = nn.Conv2d(embed_dim, NUM_TOKENS, kernel_size=1, bias=False)
        self.conv_features2 = nn.Conv2d(embed_dim, NUM_TOKENS, kernel_size=1, bias=False)
        self.conv_features3 = nn.Conv2d(embed_dim, NUM_TOKENS, kernel_size=1, bias=False)
        self.conv_features4 = nn.Conv2d(embed_dim, NUM_TOKENS, kernel_size=1, bias=False)

        self.conv1 =nn.Sequential(
            nn.Conv2d(NUM_TOKENS, NUM_TOKENS, kernel_size=1),
            nn.LeakyReLU(0.02),
            nn.BatchNorm2d(NUM_TOKENS),
            nn.Dropout(0.2),
            )
        self.conv2 = nn.Sequential(
            nn.Conv2d(NUM_TOKENS, NUM_TOKENS, kernel_size=1),
            nn.LeakyReLU(0.02),
            nn.BatchNorm2d(NUM_TOKENS),
            nn.Dropout(0.2),
        )
        self.conv3 = nn.Sequential(
            nn.Conv2d(NUM_TOKENS, NUM_TOKENS, kernel_size=3, padding=1),
            nn.LeakyReLU(0.02),
            nn.BatchNorm2d(NUM_TOKENS),
            nn.Dropout(0.2),
        )
        self.conv4 = nn.Sequential(
            nn.Conv2d(NUM_TOKENS, NUM_TOKENS, kernel_size=3, padding=1),
            nn.LeakyReLU(0.02),
            nn.BatchNorm2d(NUM_TOKENS),
            nn.Dropout(0.2),
        )
        self.smooth = nn.Conv2d(NUM_TOKENS*4, NUM_TOKENS, kernel_size=3, stride=1, padding=1)

        self.conv5 = nn.Sequential(
            nn.Conv2d(NUM_TOKENS, num_em, kernel_size=1),
            nn.LeakyReLU(0.02),
            nn.BatchNorm2d(num_em),
            nn.Dropout(0.2),
        )

        self.sumtoone = SumToOne(scale)
        self.decoder = Decoder(num_em, channels)

        image_size = 1024 # 输入影像大小
        ckpt_pth = "/home/kt22/SpectraF/ckpts/SpectralF-b-0705.pth" # 参数地址
        self.sam = _build_spectralF(
                encoder_embed_dim=768,
                encoder_depth=12,
                encoder_num_heads=12,
                encoder_global_attn_indexes=[2, 5, 8, 11],
                checkpoint=ckpt_pth,
                image_size=image_size,
        ).to(device)


    def _upsample_add(self, x, y):
        '''Upsample and add two feature maps.
        Args:
          x: (Variable) top feature map to be upsampled.
          y: (Variable) lateral feature map.
        Returns:
          (Variable) added feature map.
        Note in PyTorch, when input size is odd, the upsampled feature map
        with `F.upsample(..., scale_factor=2, mode='nearest')`
        maybe not equal to the lateral feature map size.
        e.g.
        original input size: [N,_,15,15] ->
        conv2d feature map size: [N,_,8,8] ->
        upsampled feature map size: [N,_,16,16]
        So we choose bilinear upsample which supports arbitrary output sizes.
        '''
        _, _, H, W = y.size()
        return F.interpolate(x, size=(H, W), mode='bilinear', align_corners=True) + y

    @staticmethod
    def weights_init(m):
        if type(m) == nn.Conv2d:
            nn.init.kaiming_normal_(m.weight.data)
            nn.init.normal_(m.weight.data, mean=0.0, std=0.3)
# spectralF
    def getAbundances(self, x):
        with torch.no_grad():
            multi_scale_features = self.sam.image_encoder(x, False, spectral_lengths)
        H, W = x.shape[2], x.shape[3]
        img_fea = []  # x: list : 5
        img_fea.append(multi_scale_features[0])
        img_fea.append(multi_scale_features[1])
        img_fea.append(multi_scale_features[2])
        img_fea.append(multi_scale_features[3])

        # logging.info(img_fea[0].shape)
        # logging.info(img_fea[1].shape)
        # logging.info(img_fea[2].shape)
        # logging.info(img_fea[3].shape)

        x = []
        # x.append(img_fea[0])
        ops = [self.conv_features1, self.conv_features2, self.conv_features3, self.conv_features4]
        for i in range(len(ops)):
            x.append(ops[i](img_fea[i]))
        # logging.info(x[0].shape, x[1].shape,x[2].shape,x[3].shape)
        p4 = self.conv1(x[3]) #
        # logging.info(p4.shape)
        p3 = self.conv2(x[2])
        # logging.info(p3.shape)
        p2 = self.conv3(x[1])
        # logging.info(p2.shape)
        p1 = self.conv4(x[0])
        # logging.info(p1.shape)
        p1 = torch.cat([p1,p2,p3,p4], dim=1)

        p1 = F.interpolate(p1, size=(H, W), mode='bilinear', align_corners=True)
        p1 = self.smooth(p1)
        x = self.conv5(p1)
        abunds = self.sumtoone(x)
        abunds = abunds
        return abunds
    

    def forward(self, patch):
        abunds = self.getAbundances(patch)
        output = self.decoder(abunds)
        return abunds,output

    def getEndmembers(self):
        endmembers = self.decoder.getEndmembers()
        if endmembers.shape[2] > 1:
            endmembers = np.squeeze(endmembers).mean(axis=2).mean(axis=2)
        else:
            endmembers = np.squeeze(endmembers)
        return endmembers



class SumToOne(nn.Module):
    def __init__(self, scale=1):
        super(SumToOne, self).__init__()
        self.scale = scale
    def forward(self, x):
        x = F.softmax(self.scale * x, dim=1)
        return x
class weightConstraint(object):
    def __init__(self):
        pass
    def __call__(self, module):
        if hasattr(module, 'weight'):
           # logging.info("Entered")
            w = module.weight.data
            w = torch.clamp_min(w, 0)
            module.weight.data = w
            
class Decoder(nn.Module):
    def __init__(self, num_em, channels):
        super(Decoder, self).__init__()
        kernel=1
        # logging.info(num_em)
        # logging.info(channels)
        # num_em=4
        # channels=314
        padding = kernel //2
        self.decoder =nn.Conv2d(in_channels=num_em,
                                out_channels=channels,
                                kernel_size=kernel,stride=1,padding=padding, bias=False)
        self.relu = nn.ReLU()

    def forward(self, code):
        code = self.relu(self.decoder(code))
        return code

    def getEndmembers(self):
        constraints = weightConstraint()
        self.decoder.apply(constraints)
        return self.decoder.weight.data

import os
import glob
import numpy as np
import scipy.io as sio
import h5py

import logging
import sys

# 配置 logging
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(message)s',
    handlers=[
        logging.FileHandler("/data1/kt22/Mars_CRISM/output_abd/output5.log"),  # 输出到文件
        logging.StreamHandler(sys.stdout)   # 同时输出到终端
    ]
)

# # 七个区域文件夹（顺序和实际路径一致）
# region_folders = [
#     "90S-65S", "65S-30S", "30S-0", 
#     "0-17N", "17N-30N", "30N-65N", "65N-90N"
# ]
region_folders = [
    "90S-65S"
]
base_pre_dir = "/data1/kt22/Mars_CRISM"
endmembers_dir = "/data1/kt22/Mars_CRISM/output_endmembers1"
# 遍历所有 endmembers 文件
endmember_files = glob.glob(os.path.join(endmembers_dir, '*_endmembers.mat'))
# start_from_id = 'frt0000b23c'  # 指定从这个 ID 开始运行之后的项
# start_flag = False
for path1 in endmember_files:
# path1="/data1/kt22/Mars_CRISM/output_endmembers/frt0000a425_endmembers.mat"
    filename = os.path.basename(path1)  # "frt0000a425_endmembers.mat"
    id = filename.split('_')[0]        # "frt0000a425"
    # if not start_flag:
    #     if id == start_from_id:
    #         start_flag = True  # 开始处理后续项
    #     continue
    logging.info(f"Processing ID: {id}")
    with h5py.File(path1, 'r') as f:
        # logging.info(list(f.keys()))
        wavelengths = f['wavelengths'][:]
        wavelengths = wavelengths.flatten()
        final_endmembers = f['final_endmembers'][:]
    if isinstance(final_endmembers, np.ndarray) and final_endmembers.dtype.names == ('real', 'imag'):
        final_endmembers = final_endmembers['real']
    spectral_lengths = (wavelengths*1000).tolist()
    # logging.info(final_endmembers.shape)
    if final_endmembers.shape[0] == 1:
        continue

    path2="/home/kt22/Mars/global/crism_lib_new.mat"
    with h5py.File(path2, 'r') as f:
        # logging.info(list(f.keys()))
        lib_spec_group = f['lib_spec']
        # logging.info("Fields in lib_spec:", list(lib_spec_group.keys()))
        wavelength_refs = lib_spec_group['wavelength']
        wavelength_ref = wavelength_refs[1]
        all_wave = f[wavelength_ref[0]][()]
    all_wave = all_wave.flatten()
    # logging.info(all_wave.shape)
    indices = [np.where(np.isclose(all_wave, w, rtol=1e-5))[0][0] for w in wavelengths]
# logging.info(spectral_lengths)
# logging.info(wavelengths.shape)

    # 遍历所有区域路径，尝试寻找对应 pre 文件
    found = False
    for region in region_folders:
        pre_path = os.path.join(base_pre_dir, region, "output", f"{id}_pre.mat")
        if os.path.exists(pre_path):
            # logging.info(f"Found pre file: {pre_path}")
            # path = "/data1/kt22/Mars_CRISM/17N-30N/output/frt0000a425_pre.mat"
            with h5py.File(pre_path, 'r') as f:
                # logging.info(list(f.keys()))
                img = f['hyper_new'][:]
                # logging.info("Shape of data:", img.shape)
                img = np.transpose(img, (2, 1, 0))
            rows, cols, bands = img.shape
            rows1, cols1, bands1 = img.shape
            X= img.reshape(-1, bands).T
            img=np.transpose(img, (2, 0, 1))

            img = img[indices, :, :]
            X = X[indices, :]
            init_em = final_endmembers.T
        
            if rows > cols:
                padding_width = rows - cols
                padding_before = padding_width // 2
                padding_after = padding_width - padding_before
                # 填充列（最后一个维度）
                img = np.pad(img, ((0, 0), (0, 0), (padding_before, padding_after)), mode='symmetric')
            elif cols > rows:
                padding_height = cols - rows
                padding_before = padding_height // 2
                padding_after = padding_height - padding_before
                # 填充行（中间维度）
                img = np.pad(img, ((0, 0), (padding_before, padding_after), (0, 0)), mode='symmetric')
            # 如果已经是方形就不处理

            # padding_width = rows - cols
            # padding_before = padding_width // 2
            # padding_after = padding_width - padding_before
            # # 使用 np.pad 函数进行对称填充
            # img = np.pad(img, ((0, 0), (0, 0), (padding_before, padding_after)), mode='symmetric')

            # logging.info(img.shape)
            img = np.transpose(img, axes=(1, 2, 0))
            # img = read_img(path)
            # img = (img - img.min())/(img.max() - img.min())
            num_em = final_endmembers.shape[0]
            channels = img.shape[2]
            # logging.info(num_em)
            # logging.info(channels)
            img_size_test=32

            import argparse
            args = argparse.Namespace(
                # H=642,
                NUM_TOKENS=64,
                # W=579,
                W_AB=0.35,
                W_TV=0.1,
                batch_size=16,
                # channels=314,
                embed_dim=768,
                epochs=100,
                gamma=0.9,
                img_size=32,
                interval=3,
                kernel=1,
                lr=0.0001,
                # num_em=4,
                num_patches=400,
                patch_size=32,
                scale=1,
                seed=111,
                seg_patches=2,
                use_checkpoint=True,
                weight_decay=0.05
            )
            args.H = img.shape[0]
            args.W = img.shape[1]
            args.channels = img.shape[2]
            args.num_em = final_endmembers.shape[0]

            import skimage
            input_img = skimage.transform.resize(img, (1024,1024))
            input_img = torch.from_numpy(input_img).permute((2,0,1))
            input_img = input_img.unsqueeze(0)
            input_img = input_img/input_img.max()

            model = Segmenter(num_em,channels).to(device)

            model_dict = model.state_dict()
            # logging.info('---------NOTE: Endmember initialized by VCA---------')
            model_dict['decoder.decoder.weight'][:, :, args.kernel // 2, args.kernel // 2] = torch.from_numpy(
                init_em).float()
            model.load_state_dict(model_dict)
            model.to(device)
            optim_wrapper = dict(
                optimizer=dict(type='AdamW', lr=args.lr, betas=(0.9, 0.999), weight_decay=args.weight_decay),
                #optimizer=dict(type='SGD', lr=args.lr, weight_decay=args.weight_decay),
                # constructor='LayerDecayOptimizerConstructor_ViT',
                paramwise_cfg=dict(num_layers=12, layer_decay_rate=0.9, ))
            optimizer = build_optim_wrapper(model, optim_wrapper)
            scheduler = torch.optim.lr_scheduler.CosineAnnealingLR(optimizer.optimizer, args.epochs, eta_min=0, last_epoch=-1)

            logging.info("start training")
            # logging.info(args)
            t0 = time.time()
            L, L_sad, L_ab, L_tv = [], [], [], []
            for _epoch in range(0, args.epochs):
                scheduler.step()
                model.train()
                l, l_sad, l_ab, l_tv = 0, 0, 0, 0
                for i in range(10):
                    # logging.info(i)
                    model.train()
                    data = input_img.to(device).float()
                    # logging.info(data.shape)
                    # data = train_transform(data)
                    # logging.info(data.shape)
                    abunds, output = model(data)
                    # logging.info(output.shape)
                    # logging.info(HH)
                    # logging.info(WW)
                    loss_sad = SAD_loss(data, output)
                    # logging.info(loss_sad)
                    loss_ab = 0*args.W_AB * torch.sqrt(abunds).mean()
                    endmembers = model.getEndmembers()
                    # if endmembers.dim() == 1:
                    #     endmembers = endmembers.unsqueeze(0)
                    loss_tv = args.W_TV * (torch.abs(endmembers[:, 1:] - endmembers[:, :(-1)]).sum())
                    loss = loss_sad + loss_tv
                    # loss = loss_sad + loss_ab
                    optimizer.zero_grad()
                    loss.backward()
                    optimizer.step()
                    with torch.no_grad():
                        model.decoder.decoder.weight[:, :, args.kernel // 2, args.kernel // 2] = torch.from_numpy(
                            init_em).float().to(device)
                    l += loss.item()
                    l_sad += loss_sad.item()
                    l_ab += loss_ab.item()
                    l_tv += loss_tv.item()

                l = l / (i + 1)
                l_sad = l_sad / (i + 1)
                l_ab = l_ab / (i + 1)
                l_tv = l_tv / (i + 1)
                L.append(l)
                L_sad.append(l_sad)
                L_ab.append(l_ab)
                L_tv.append(l_tv)


                log_path = f'/data1/kt22/Mars_CRISM/output_abd/{id}_train_log.txt'  # 根据id生成日志文件名
                if _epoch % 2 == 0:
                    log_str = 'epoch [{}/{}], train loss:{:.4f}, loss_sad:{:.4f}, loss_ab:{:.4f}\n'.format(
                    _epoch + 1, args.epochs, l, l_sad, l_ab)
                if _epoch % 20 == 0:
                    logging.info(log_str)
                with open(log_path, 'a') as f:
                    f.write(log_str)
                
                if _epoch % 50 == 0:
                    logging.info('---------func: whole_train_model--------------')
                    model.eval()
                    # torch.save(model.state_dict(), f'/home/kt22/SpectraF/demos/model_epoch{_epoch}.pth')
                    with torch.no_grad():
                        endmembers = model.getEndmembers().detach().cpu().numpy()
                        abunds, output = model(data)
                        abunds = abunds.detach().cpu().numpy()
                        abundances = abunds[0,:,:,:]
                        num_em, H_out, W_out = abundances.shape
                        abundances_resized = np.zeros((num_em, rows1, cols1), dtype=abundances.dtype)
                        for i in range(num_em):
                            abundances_resized[i] = skimage.transform.resize(abundances[i], (rows1, cols1), order=1, preserve_range=True, anti_aliasing=True)
                        result_save_file = f'/data1/kt22/Mars_CRISM/output_abd/{id}_train_spectralF{_epoch}.mat'
                        sio.savemat(result_save_file, {'decoder_weight': endmembers, 'abundances':abundances_resized})
                        # logging.info('Abundance: ', abundances.shape)

            logging.info('---training is successfully down---')

            logging.info('---------func: whole_test_model--------------')
            model.eval()
            endmembers = model.getEndmembers().detach().cpu().numpy()
            abunds, output = model(data)
            abunds = abunds.detach().cpu().numpy()
            abundances = abunds[0,:,:,:]

            # logging.info('Abundance: ', abundances.shape)
            rows, cols, bands = img.shape
            num_em, H_out, W_out = abundances.shape
            abundances_resized = np.zeros((num_em, rows1, cols1), dtype=abundances.dtype)
            for i in range(num_em):
                abundances_resized[i] = skimage.transform.resize(abundances[i], (rows1, cols1), order=1, preserve_range=True, anti_aliasing=True)
            logging.info(f'Resized abundances shape: {abundances_resized.shape}')

            result_save_file = f'/data1/kt22/Mars_CRISM/output_abd/{id}_spectralF.mat'
            sio.savemat(result_save_file, {'decoder_weight': endmembers, 'abundances':abundances_resized})

            found = True
            break  # 找到就退出区域循环

    if not found:
        logging.info(f"Warning: {id}_pre.mat not found in any region.")

# logging.info("Batch processing complete.")
