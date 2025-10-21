%% 获取比值光谱中的分母中性光谱，加入crism光谱库，共32条进行全局匹配，匹配结果保存于fullmatch

clear
clc
close all
addpath(genpath('pre'));
addpath(genpath('SAED_SGSNMF'));
addpath(genpath('match'));
% 光谱库
load('F:\Mars-global\new_code\crism_lib_new.mat');

save_path = 'J:\65N-90N\output\match\';
folder_path1 = 'J:\65N-90N\output\spectral\';
folder_path2 = 'J:\65N-90N\output\pre\';
folder_path3 = 'J:\65N-90N\output\unmixing\';
excel_path = 'J:\65N-90N\65N-90N.xlsx';

data_table=readtable(excel_path);
ID_data=data_table.ProductId;
id_array = {};
invalid_bands={};
for i=1:size(ID_data,1)
    ID=cell2mat(ID_data(i));
    load([folder_path1,ID(1:11), '_spectral.mat']);
    load([folder_path2,ID(1:11), '_pre.mat']);
    below_315 = delete_band(delete_band < 315);
    if all(delete_band > 315) || (isequal(below_315, [171,172,173]) && any(delete_band > 315))
    else
        invalid_bands{end+1} = ID;  % 保存不符合条件的 delete_band
    end

    % 选择中性光谱
    % 假设 spectral_image 是一个包含 60 个字段的结构体，每个字段是 m x n 的矩阵
%     threshold = 0.005;
    fields = fieldnames(spectral_images); % 获取所有字段名称
    num_fields = numel(fields); % 光谱特征的数量，应该是 60
    exclude_fields = [1, 2, 3, 4, 5, 6, 9,10,11,12,17,22,26,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60]; % 要排除的字段索引
    % 创建一个逻辑掩膜，标记所有光谱特征参数值小于 0.005 的区域
    mask = true(size(spectral_images.(fields{1}) )); % 初始化掩膜，基于第一个字段的大小
    for j = 1:num_fields
        if ismember(j, exclude_fields)
            continue;
        end
        field_data = spectral_images.(fields{j}); % 获取当前字段的光谱数据
        % 计算中位数和标准差
        median_val = median(field_data(:));
        std_val = std(field_data(:));
        threshold = median_val + 1.5 * std_val; % 设置阈值为中位数 + 1.5 * 标准差
        mask = mask & (field_data < threshold); % 对每个字段都进行条件检查
    end
    CC = bwconncomp(mask,4); % 连通区域标记
    stats = regionprops(CC, 'Area', 'PixelIdxList'); % 计算所有区域的面积和像素索引
    % 找到面积最大的区域索引
    [~, max_area_index] = max([stats.Area]);
    if isempty(max_area_index)
        id_array{end+1} = ID;
        mean_spectrum = mean(hyper_new, [1, 2]);
    else
        max_region_pixels = stats(max_area_index).PixelIdxList;
        region_spectrum = zeros(size(hyper_new, 3), length(max_region_pixels)); % p x k 矩阵，p 为波段数，k 为区域像元数
        for j = 1:size(hyper_new, 3)
            L=hyper_new(:,:,j);
            region_spectrum(j, :) = L(max_region_pixels); % 获取该区域像元的光谱数据
        end
        mean_spectrum = mean(region_spectrum, 2); % 沿列方向计算均值
        mean_spectrum=mean_spectrum';
%         labeled_image = labelmatrix(CC); % 获取每个连通区域的标签
%         RGB_image = label2rgb(labeled_image, 'jet', 'k', 'shuffle');
%         imshow(RGB_image);
    end
    
    % 构建光谱库，波段对齐
    load([folder_path3,ID(1:11), '_unmixing.mat']);
    wavelengths=lib_spec(2).wavelength;
    wavelengths(delete_band)=[];
%     delete_band_new=union(delete_band, [171,172,173]);
    new_lib = struct();
    for ii = 1:31
        current_spec = lib_spec(ii).spec_new;
        new_lib(ii).name = lib_spec(ii).name;
        current_spec = [current_spec(1:170); 0; 0; 0; current_spec(171:312)];
        new_lib(ii).spec_new = current_spec;
        
        current_spec_1 = lib_spec(ii).soil_spec_new;
        current_spec_2 = lib_spec(ii).ratio;
        current_spec_1 = [current_spec_1(1:170); 0; 0; 0; current_spec_1(171:312)];
        current_spec_2 = [current_spec_2(1:170); 0; 0; 0; current_spec_2(171:312)];
        new_lib(ii).soil_spec_new = current_spec_1;
        new_lib(ii).ratio = current_spec_2;
    end
    for m = 1:31
        current_spec = new_lib(m).spec_new;
        valid_delete_band = intersect(delete_band, 1:numel(current_spec));
        current_spec(valid_delete_band) = [];
        new_lib(m).spec_new = current_spec;

        current_spec_1 = new_lib(m).soil_spec_new;
        current_spec_2 = new_lib(m).ratio;
        current_spec_1(valid_delete_band) = [];
        current_spec_2(valid_delete_band) = [];
        new_lib(m).soil_spec_new = current_spec_1;
        new_lib(m).ratio = current_spec_2;
    end
    t=size(new_lib(1).spec_new,1);
    endspec_nmf=endspec_nmf(1:t,:);
    mean_spectrum=mean_spectrum(1:t);
    wavelengths=wavelengths(1:t);
    zero_indices = new_lib(1).spec_new == 0; 
    if any(zero_indices)
        for m = 1:31
            new_lib(m).spec_new(zero_indices) = [];
            new_lib(m).soil_spec_new(zero_indices) = [];
            new_lib(m).ratio(zero_indices) = [];
        end
        endspec_nmf(zero_indices, :) = [];
        mean_spectrum(zero_indices) = [];
        wavelengths(zero_indices) = [];
    end

    % 将中性区域加入光谱库一起匹配
    new_lib(32).name='soil_medium';new_lib(32).spec_new=mean_spectrum;
    % 全局匹配
    t=size(new_lib(1).spec_new,1);
    a=zeros(t,32);
    for k=1:32
        a(:,k)=new_lib(k).spec_new;
    end
    fullmatch = struct();
    for k=1:size(endspec_nmf,2)
        [SAD, table_acos] = sam(a, endspec_nmf(:,k));
        valid_indices = (SAD(2, :) == 1);
%         spectra(1,:)=new_lib(valid_indices).spec_new;
%         spectra(2,:)=endspec_nmf(:,k);
%         labels={new_lib(valid_indices).name,num2str(k)};
%         plot_spectra(wavelengths, spectra, labels);
        fullmatch(k).num=num2str(k);fullmatch(k).name=new_lib(valid_indices).name;
        fullmatch(k).end=endspec_nmf(:,k);fullmatch(k).lib=new_lib(valid_indices).spec_new;
        fullmatch(k).sad_max=SAD(3, valid_indices);fullmatch(k).sad=SAD;
    end
    fullmatch(1).wave=wavelengths;fullmatch(1).new_lib=new_lib;
    save(fullfile(save_path, [ID(1:11), '_fullmatch.mat']), 'fullmatch');
end


% 光谱匹配

% 局部匹配，吸收特征
% 光谱库中的影像的局部特征的阈值，单条光谱
% 选前五个最大的，符合哪种矿物

% 平滑
% 匹配滤波

% 匹配后从原始影像中丰度最大位置进行匹配（局部or全局）


% 图像显示

