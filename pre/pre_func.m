function [hyper_new, lines_new, samples_new, bands_new, delete_band,envi_x0,envi_y0] = pre_func(hyper, shp)

% 输入：读取的原始MTRDR影像
% 删除异常值-裁剪-移除坏波段
% 输出：hyper_new 行*列*波段

% CRISM影像去掉背景值或异常值
% hyper(hyper==65535) = -0.0001;
hyper(hyper>1) = -0.0001;
hyper(hyper<0) = -0.0001;
hyper=reshape(hyper,shp(1),shp(2),shp(3));
hyper=permute(hyper,[2,1,3]);
lines=shp(2);
samples=shp(1);
bands = shp(3);

%影像预处理
% mask
band1 = hyper(:,:,1);
mask = ones(size(band1));
mask(band1==-0.0001)=0;
% rectangle
[x0,x1,y0,y1] = hyper_rectangle(mask,lines,samples);
lines_new = x1-x0+1;
samples_new = y1-y0+1;
hyper_new = hyper(x0:x1,y0:y1,:);
mask = mask(x0:x1,y0:y1,:);
% envi中应该导入的偏移量
envi_x0=-(y0-1);
envi_y0=-(x0-1);
%remove bands
% hyper = hyper(:,:,1:300); %CRISM通常采用0.4~2.5um的波段
% bands = 300;
temp_bands = bands;
delete_band = [];
for l=1:bands
    band_X = hyper_new(:,:,l);
    abnormal_pixel = band_X(mask==1)<0;
    if sum(abnormal_pixel)>0
        delete_band = [delete_band,l];
        temp_bands = temp_bands-1;
    end
end
hyper_new(:,:,delete_band)=[]; %去掉有异常的波段
bands_new = temp_bands;

% outpath='F:\synth\CRISM\pre\frt9326\';
% str='frt9326';
% hyper=permute(hyper,[2,1,3]);
% [samples, lines, bands] = size(hyper);
% % for writeout
% enviwrite(hyper,  samples, lines , bands, [outpath,str]);


