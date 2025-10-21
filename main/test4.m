%% 影像光谱参数的计算（数据中好像有）
clear
clc
close all
addpath(genpath('pre'));
addpath(genpath('SAED_SGSNMF'));

% 光谱库
load('F:\Mars-global\new_code\crism_lib_new.mat');
% wavelengths=lib_spec(2).wavelength;
save_path = 'I:\30S-0\output\spectral\';
folder_path = 'I:\30S-0\output\pre\';


% 读取原始MTRDR影像
excel_path = 'I:\30S-0\30S-0.xlsx';
data_table=readtable(excel_path);
ID_data=data_table.ProductId;

num_ID=size(ID_data,1); %%修改
disp(['处理影像数一共有：',num2str(num_ID)]);
for i=48%1:num_ID
    ID=cell2mat(ID_data(i));%%修改
    disp(ID(1:11));
    load([folder_path,ID(1:11), '_pre.mat']);
    % 计算所有像素点光谱参数
    wavelengths=lib_spec(2).wavelength;
    wavelengths(delete_band)=[];
    spectral_images = calculate_spectral_params_image(hyper_new, wavelengths);
    save(fullfile(save_path, [ID(1:11), '_spectral.mat']), 'spectral_images');
    disp(['Saving results for ', ID(1:11)]);
end
        
% % 创建一个元胞数组来保存结果，避免在parfor内调用save
% num_ID=5; %%修改
% results = cell(1, num_ID);  % 假设每个工作者需要保存5个变量
% if isempty(gcp('nocreate'))
%     par_pool = parpool('local'); % 默认使用本地线程
%     fprintf('启动并行计算...\n');
% end
% parfor i=1:num_ID %%修改
%     ID=cell2mat(ID_data(i+1));
%     img_path = [folder_path, ID(1:11),'\',ID,'.img'];
%     [hyper,shp,~]=freadenvi(img_path);
%     % 预处理：删除异常值-裁剪成矩形-移除坏波段
%     [hyper_new, lines_new, samples_new, bands_new, delete_band,envi_x0,envi_y0] = pre_func(hyper, shp);
%     result = struct('hyper_new', hyper_new, 'delete_band', delete_band, 'envi_x0', envi_x0, 'envi_y0', envi_y0);
% %     save([save_path,ID(1:11),'_pre.mat'],'hyper_new','delete_band','envi_x0','envi_y0');
%     hyper_test = hyper_new(:,:,1:315); % CRISM通常采用0.4~2.6um的波段
%     % 光谱分解，hapke-端元个数估计-端元光谱提取-丰度反演
%     mu0 = mu0_data(i+1); % 入射角
%     mu1 = mu1_data(i+1) ; % 出射角
%     hyper_test1 = Hapke(hyper_test,mu0,mu1,'hapke'); % 行*列*波段
%     [lines, samples, bands] = size(hyper_test1);
%     [CN, endspec, ~] = SAED(hyper_test1);
%     [endspec_nmf,abd] = SGSNMF2(hyper_test1, CN, endspec);
%     endspec = Hapke(endspec,mu0,mu1,'rehapke');
%     endspec_nmf = Hapke(endspec_nmf,mu0,mu1,'rehapke');
%     abd = Hypershp2Imgshp(abd, samples, lines, CN);
%     abd = permute(abd, [2,1,3]);
%     % 结果保存
%     result.endspec = endspec;
%     result.endspec_nmf = endspec_nmf;
%     result.abd = abd;
%     results{i} = result; %%修改
% %     save([save_path,ID(1:11),'_unmixing.mat'],'endspec','endspec_nmf','abd');
%     disp([ID(1:11), ' has run']);
% end
% % 循环结束后，统一保存所有结果
% for i = 1:length(results)
%     ID = cell2mat(ID_data(i+1));  % 获取对应的ID %%修改
%     result=results{i};
%     hyper_new=result.hyper_new; delete_band=result.delete_band;envi_x0=result.envi_x0;envi_y0=result.envi_y0;
%     endspec=result.endspec;endspec_nmf=result.endspec_nmf;abd=result.abd;
%     save(fullfile(save_path, [ID(1:11), '_pre.mat']), 'hyper_new', 'delete_band', 'envi_x0', 'envi_y0');
%     save(fullfile(save_path, [ID(1:11), '_unmixing.mat']), 'endspec', 'endspec_nmf', 'abd');
%     disp(['Saving results for ', ID(1:11)])
% end

% 
% % 计算所有像素点光谱参数
% wavelengths(delete_band)=[];
% spectral_images = calculate_spectral_params_image(hyper_new, wavelengths);
% 
% % 选择中性光谱
% 
% 
% % 选择波段1-2.6（可更改）
% wavelengths([171,172,173])=[]; % 和光谱库中的波段对齐

% 光谱匹配


% 图像显示

