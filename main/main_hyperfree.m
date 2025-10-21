
clc
clear
close all
addpath F:\Mars-global\2025\global\code
mineral_to_params = containers.Map();
mineral_to_params('hematite') = {'BD860_2'};     % 矿物需同时满足多个参数
mineral_to_params('plagioclase') = {'R1300'};
mineral_to_params('lcp') = {'LCPINDEX2','OLINDEX3'};mineral_to_params('hcp') = {'HCPINDEX2','OLINDEX3'};
mineral_to_params('fe olivine') = {'OLINDEX3'};mineral_to_params('mg olivine') = {'OLINDEX3'};
mineral_to_params('al smectite') = {'BD2210_2','BD1900_2'};
mineral_to_params('kaolinite') = {'BD2165','BD2190','MIN2200'};
mineral_to_params('illite muscovite') = {'BD2355','D2200','BD1400'};
mineral_to_params('margarite') = {'BD2355','BD2190'};
mineral_to_params('hydrated silica') = {'MIN2250','BD2250','BD1900r2'};
mineral_to_params('fe smectite') = {'BD2290'};mineral_to_params('mg smectite') = {'BD2290'};mineral_to_params('fe smectite-1') = {'D2300'};mineral_to_params('mg smectite-1') = {'D2300'};
mineral_to_params('epidote') = {'BD2355','D2300'};mineral_to_params('prehnite') = {'BD2355','D2300'};mineral_to_params('chlorite') = {'BD2355','D2300'};
mineral_to_params('serpentine') = {'BD1400','D2300'};mineral_to_params('talc') = {'BD1400','D2300'};
mineral_to_params('fe ca carbonate') = {'MIN2345_2537','CINDEX2'};
mineral_to_params('mg carbonate') = {'MIN2295_2480','MIN2345_2537','BD2500_2'};
mineral_to_params('analcime') = {'BD2500_2','BD1900r2'};
mineral_to_params('alunite') = {'SINDEX2','BD2190','BD1750_2'};
mineral_to_params('bassanite') = {'SINDEX2','BD1900_2'};
mineral_to_params('poly hyd sulf') = {'SINDEX2','BD1900_2'};
mineral_to_params('mono hyd sulf') = {'BD2100_2','SINDEX2'};
mineral_to_params('gypsum') = {'BD2250','BD1750_2'};
mineral_to_params('jarosite') = {'BD2265'};
mineral_to_params('hydrox fe sulf') = {'BD2230','BD2100_2'};
mineral_to_params('co2 ice') = {'BD1435'};
mineral_to_params('h2o ice') = {'BD1500_2'};
mineral_to_params('chloride') = {'IRR2'};


mineral_to_peaks = containers.Map();
% mineral_to_peaks('hematite') = 0.86;     % 矿物需同时满足多个参数
% mineral_to_peaks('plagioclase') = 1.3;
% mineral_to_peaks('lcp') = 0.9;mineral_to_peaks('hcp') = 1;
% mineral_to_peaks('fe olivine') = 1.1;mineral_to_peaks('mg olivine') = 1.05;
mineral_to_peaks('al smectite') = 2.2;
mineral_to_peaks('kaolinite') = 2.19;
mineral_to_peaks('illite muscovite') = [2.21,2.35];
mineral_to_peaks('margarite') = [2.2,2.35];
mineral_to_peaks('hydrated silica') = 2.21;
mineral_to_peaks('fe smectite') = 2.3;mineral_to_peaks('mg smectite') = 2.3;
mineral_to_peaks('epidote') = 2.35;mineral_to_peaks('prehnite') = 2.35;mineral_to_peaks('chlorite') = 2.35;
mineral_to_peaks('serpentine') = [2.11,2.32];mineral_to_peaks('talc') = [2.32,2.4];
mineral_to_peaks('fe ca carbonate') = [2.33,2.53];
mineral_to_peaks('mg carbonate') = [2.32,2.52];
mineral_to_peaks('analcime') = [1.79,2.53];
mineral_to_peaks('alunite') = [1.77,2.17];
mineral_to_peaks('bassanite') = [1.77,2.49];
mineral_to_peaks('poly hyd sulf') = 1.93;
mineral_to_peaks('mono hyd sulf') = [2.14,2.4];
% mineral_to_peaks('gypsum') = {'BD2250','BD1750_2'};
mineral_to_peaks('jarosite') = 2.26;
mineral_to_peaks('hydrox fe sulf') = 2.23;
% mineral_to_peaks('co2 ice') = {'BD1435'};
% mineral_to_peaks('h2o ice') = {'BD1500_2'};
% mineral_to_peaks('chloride') = {'IRR2'};


% addpath(genpath('/home/kt22/Mars/global'));
% load('/home/kt22/Mars/global/crism_lib_new.mat');
load('F:\Mars-global\2025\global\crism_lib_new.mat')

% %-------0-17N---------
% folder_path1 = '/data1/kt22/Mars_CRISM/0-17N/output/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/0-17N/output/';
% folder_path3 = '/data1/kt22/Mars_CRISM/0-17N/output/';
% folder_path4 = '/data1/kt22/Mars_CRISM/0-17N/output/';
% excel_path = '/data1/kt22/Mars_CRISM/0-17N/output/match/0-17N.xlsx';
% savemat_path = '/data1/kt22/Mars_CRISM/result/0424/0-17N/017Results.mat';
% savepng_path = '/data1/kt22/Mars_CRISM/result/0424/0-17N/';
% writeexcel_path = '/data1/kt22/Mars_CRISM/result/0424/0-17N/017Results.xlsx';

% %-------17N-30N---------
% folder_path1 = '/data1/kt22/Mars_CRISM/17N-30N/output/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/17N-30N/output/';
% folder_path3 = '/data1/kt22/Mars_CRISM/17N-30N/output/';
% folder_path4 = '/data1/kt22/Mars_CRISM/17N-30N/output/';
% excel_path = '/data1/kt22/Mars_CRISM/17N-30N/output/match/17N-30N.xlsx';
% savemat_path = '/data1/kt22/Mars_CRISM/result/all/17N-30N/1730Results.mat';
% savepng_path = '/data1/kt22/Mars_CRISM/result/all/17N-30N/';
% writeexcel_path = '/data1/kt22/Mars_CRISM/result/all/17N-30N/1730Results.xlsx';
% savemat_path = '/home/kt22/Mars/global/0327/0416/tw3/tw3Results.mat';
% savepng_path = '/home/kt22/Mars/global/0327/0416/tw3/';
% writeexcel_path = '/home/kt22/Mars/global/0327/0416/tw3/tw3Results.xlsx';

% %-------30S-0---------
% folder_path1 = '/data1/kt22/Mars_CRISM/30S-0/output/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/30S-0/output/';
% folder_path3 = '/data1/kt22/Mars_CRISM/30S-0/output/';
% folder_path4 = '/data1/kt22/Mars_CRISM/30S-0/output/';
% excel_path = '/data1/kt22/Mars_CRISM/30S-0/output/match/30S-0.xlsx';
% savemat_path = '/data1/kt22/Mars_CRISM/result/all/30S-0/300Results.mat';
% savepng_path = '/data1/kt22/Mars_CRISM/result/all/30S-0/';
% writeexcel_path = '/data1/kt22/Mars_CRISM/result/all/30S-0/300Results.xlsx';

% %-------65S-30S---------
% folder_path1 = '/data1/kt22/Mars_CRISM/65S-30S/output/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/65S-30S/output/';
% folder_path3 = '/data1/kt22/Mars_CRISM/65S-30S/output/';
% folder_path4 = '/data1/kt22/Mars_CRISM/65S-30S/output/';
% excel_path = '/data1/kt22/Mars_CRISM/65S-30S/output/match/65S-30S.xlsx';
% savemat_path = '/home/kt22/Mars/global/0327/0416/65S-30S/6530Results.mat';
% savepng_path = '/home/kt22/Mars/global/0327/0416/65S-30S/';
% writeexcel_path = '/home/kt22/Mars/global/0327/0416/65S-30S/6530Results.xlsx';

% %-------30N-65N---------
% folder_path1 = '/data1/kt22/Mars_CRISM/30N-65N/output/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/30N-65N/output/';
% folder_path3 = '/data1/kt22/Mars_CRISM/30N-65N/output/';
% folder_path4 = '/data1/kt22/Mars_CRISM/30N-65N/output/';
% excel_path = '/data1/kt22/Mars_CRISM/30N-65N/output/match/30N-65N.xlsx';
% savemat_path = '/home/kt22/Mars/global/0327/0416/30N-65N/3065Results.mat';
% savepng_path = '/home/kt22/Mars/global/0327/0416/30N-65N/';
% writeexcel_path = '/home/kt22/Mars/global/0327/0416/30N-65N/3065Results.xlsx';

% %-------65N-90N---------
% folder_path1 = '/data1/kt22/Mars_CRISM/65N-90N/output/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/65N-90N/output/';
% folder_path3 = '/data1/kt22/Mars_CRISM/65N-90N/output/';
% folder_path4 = '/data1/kt22/Mars_CRISM/65N-90N/output/';
% excel_path = '/data1/kt22/Mars_CRISM/65N-90N/output/match/65N-90N.xlsx';
% savemat_path = '/home/kt22/Mars/global/0327/0416/65N-90N/6590Results.mat';
% savepng_path = '/home/kt22/Mars/global/0327/0416/65N-90N/';
% writeexcel_path = '/home/kt22/Mars/global/0327/0416/65N-90N/6590Results.xlsx';


% %-------MICA---------
% folder_path1 = '/data1/kt22/Mars_CRISM/MICA/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/MICA/pre/';
% folder_path3 = '/data1/kt22/Mars_CRISM/MICA/unmixing/';
% folder_path4 = '/data1/kt22/Mars_CRISM/MICA/spectral/';
% excel_path = '/data1/kt22/Mars_CRISM/MICA/MICA.xlsx';
% savemat_path = '/home/kt22/Mars/global/0327/0416/MICA/MICAResults.mat';
% savepng_path = '/home/kt22/Mars/global/0327/0416/MICA/';
% writeexcel_path = '/home/kt22/Mars/global/0327/0416/MICA/MICAResults.xlsx';

% data_table=readtable(excel_path);
% ID_data=data_table.ProductId;
% data_TW3 = [616, 620, 623, 624, 637, 639, 646, 651, 653, 655, 659, 664, 674, 675, 676, 677, 681, 685, 692, 693, 694, 697, 698, 701, 710, 751, 752, 757, 760, 761, 763, 782];
% data_utopia = [922,18, 31, 43, 84, 101, 112, 162, 256, 257, 262, 263, 266, 275, 283, 301, 302, 311, 312, 313, 342, 354, 401, 402, 408, 435, 468, 506, 515, 607, 670, 711, 716, 718, 735, 739, 775, 825, 831, 835, 839, 840, 848, 858, 861, 865, 952, 967, 971, 1026, 1052, 1053, 1062, 1064, 1068, 1073, 1081, 1082, 1084, 1105, 1109];
% data_MICA1=[32,44,250,286,340,353,474,489,493,527,752];
% data_GT1730 = [639,12, 32, 37, 40, 44, 60, 64, 68, 80, 100, 122, 142, 144, 149, 152, 181, 187, 190, 209, 250, 285, 286, 287, 299, 303, 304, ...
%     306, 330, 340, 348, 353, 354, 358, 361, 362, 365, 369, 420, 434, 435, 442, 447, 448, 451, 456, 466, 472, 474, 478, 489, 492, 493, 494, ...
%     495, 496, 527, 564, 595, 615, 623, 646, 651, 664, 681, 685, 752, 1046];
% data_GT017 = [1, 123, 240, 323, 339, 398, 646, 713, 727, 1064, 1065, 1089];
% data_GT3065 = [28, 489, 1094, 1270, 1294, 1298];
% data_GT6590 = [589, 723, 754, 930, 972];
% data_GT300 = [6, 24, 62, 89, 99, 102, 108, 115, 118, 128, 134, 135, 139, 143, 144, 152, 157, 165, 189, 198, 249, 334, 338, 358, 409, 425, 513, 567, 589, 622, 734, 816, 856, 894, 1178, 1211, 1215, 1235, 1255, 1256, 1269, 1336, 1380, 1398, 1416, 1423, 1424, 1456, 1467, 1478, 1487, 1488, 1503, 1506, 1511, 1526, 1540, 1543, 1548, 1552, 1560, 1619, 1680, 1714, 1837, 1847, 1853, 1931, 1955, 2094, 2105, 2767, 2769, 2781, 2792, 2802, 2858, 3001, 3166, 3193, 3306];
% data_GT6530 = [622, 1054, 1166, 1227, 1249, 1313, 1326, 1398, 1402, 1409, 1412, 1414, 1434, 1436];
% 30N-65N
folder_path4='I:\17N-30N\output\spectral\';
folder_path1='I:\17N-30N\output\match\';
folder_path2='I:\17N-30N\output\pre\';
folder_path3 = 'I:\17N-30N\output\unmixing\';
% output_folder='F:\Mars-global\2025\global\result\result20250501\hyperfree\1\';
output_folder='F:\Mars-global\2025\global\result\result20250501\hyperfree\1\output_abd\';
mainTable = readtable('F:\Mars-global\2025\global\result\result20250501\0519\all_mineral2.xls');
id_list = string(mainTable.ID);
name_list = string(mainTable.name);
target_prefix = 'frt00003e12';
id_match = startsWith(id_list, target_prefix);
row_indices = find(id_match);
target_name = 'mg carbonate';
final_rows = find(id_match & name_list == target_name);
[~, position_in_subset] = ismember(final_rows, row_indices);

load(['F:\Mars-global\2025\global\result\result20250501\hyperfree\1\output_abd\',[target_prefix '_spectralF.mat']]);
load([folder_path4,target_prefix, '_spectral.mat']);
load([folder_path3,target_prefix, '_unmixing.mat']);
% abd=abundances(position_in_subset,:,:);
abd=abd(:,:,position_in_subset);
abd=squeeze(double(abd));
spec=decoder_weight(:,position_in_subset);
fig = figure('Visible', 'on');
[r, c] = size(abd);
p1 = imshow(abd, [0 1]);
colormap("jet"); colorbar;
set(gca, 'Position', [0.05, 0.05, 0.85, 0.85]);
saveas(fig, fullfile(output_folder, [target_prefix '_abd.png']));
load([folder_path1,target_prefix, '_fullmatch.mat']);
load([folder_path2,target_prefix, '_pre.mat']);
new_lib = fullmatch(1).new_lib;temp1=new_lib(32).spec_new;temp1=reshape(temp1,size(new_lib(31).spec_new,1),1);new_lib(32).spec_new=temp1;
wavelengths=fullmatch(1).wave;wavelengths=wavelengths(77:end);
all_wave=lib_spec(2).wavelength;
all_wave(delete_band)=[];
[~, indices] = ismember(wavelengths, all_wave);
figure;
plot(wavelengths, spec, 'r', 'LineWidth', 1.5);

% priority_fields = {'BD860_2', 'R1300', 'OLINDEX3', 'LCPINDEX2','HCPINDEX2','BD2210_2', 'BD1900_2', 'BD2165', 'BD2190', ...
%             'MIN2200', 'BD2355', 'D2200', 'BD1400', 'MIN2250', 'BD2250', 'BD1900r2', 'BD2290', 'D2300', 'BD2500_2', 'IRR2', 'MIN2345_2537', ...
%             'CINDEX2', 'MIN2295_2480', 'SINDEX2', 'BD2100_2', 'BD2265', 'BD1750_2', 'BD2230', 'BD1435', 'BD1500_2'};
priority_fields = {'MIN2295_2480', 'MIN2345_2537', 'BD2500_2'};
num_fields = numel(priority_fields);
num=1;k=num;
r_values = zeros(num_fields, num);
p_values = zeros(num_fields, num);
r_weighted_values = zeros(num_fields, num);

abundance=abd;
abundance_1 = abundance(:);   % 获取丰度数据和光谱参数
valid_mask = (abundance_1 >= 0.001);
abundance_filtered = abundance_1(valid_mask);
valid_params = {};

for s = 1:num_fields
    field_name = priority_fields{s};  % 获取当前字段名称
    spectral_param = spectral_images.(field_name);  % 取出当前光谱参数
    fig = figure('Visible', 'on');
    [r, c] = size(spectral_param);
    p1 = imshow(spectral_param, [0 max(max(spectral_param))]);
    colormap("jet"); colorbar;
    set(gca, 'Position', [0.05, 0.05, 0.85, 0.85]);
    saveas(fig, fullfile(output_folder, [target_prefix '_para.png']));
    spectral_param_1 = spectral_param(:);  % 展平为列向量
    spectral_param_filtered = spectral_param_1(valid_mask);
    % 计算相关系数
    [r_matrix, p_matrix] = corrcoef(spectral_param_filtered, abundance_filtered);
    r_values(s, k) = r_matrix(2);
    % 计算加权相关系数
    weights = abundance_filtered / max(abundance_filtered);  % 归一化权重
    x_weighted_mean = sum(weights .* spectral_param_filtered) / sum(weights);
    y_weighted_mean = sum(weights .* abundance_filtered) / sum(weights);
    nom = sum(weights .* (spectral_param_filtered - x_weighted_mean) .* (abundance_filtered - y_weighted_mean));
    denom = sqrt(sum(weights .* (spectral_param_filtered - x_weighted_mean).^2) * sum(weights .* (abundance_filtered - y_weighted_mean).^2));
    r_weighted_values(s, k) = nom / denom;
end


required_params = priority_fields;  % 获取该矿物的必需参数
abundance_thresh = prctile(abundance_filtered, 90);
window_size = 5;
filter_kernel = ones(window_size, window_size) / (window_size^2);
abundance_smooth = conv2(abundance, filter_kernel, 'same');
high_param_mask = (abundance_smooth > abundance_thresh);
            
% 遍历每个必需参数，找到同时满足多个参数的高参数区域  % 高丰度 & 高参数区域
for param_idx = 1:length(required_params)
    param_name = required_params{param_idx};
    spectral_param = spectral_images.(param_name);  % 获取当前参数
    spectral_param_1 = spectral_param(:);  % 展平为列向量
    spectral_param_filtered = spectral_param_1(valid_mask);
    param_thresh = prctile(spectral_param_filtered(:), 90);  % 设置参数的阈值（例如90百分位）
    parameter_smooth = conv2(spectral_param, filter_kernel, 'same');
    high_param_mask = high_param_mask & (parameter_smooth > param_thresh);  % 逻辑与操作
end

% 获取连通区域
spectral_angle_distance = @(a,b) acos( dot(a,b) ./ (norm(a)*norm(b)) );
CC = bwconncomp(high_param_mask);
filtered_mask = false(size(high_param_mask));
valid_region_idx = [];mean_spectrum=zeros(CC.NumObjects,size(spec,1));sad=zeros(CC.NumObjects,1);
for k = 1:CC.NumObjects
    mask_k = false(size(high_param_mask));
    mask_k(CC.PixelIdxList{k}) = true;
    props = regionprops(mask_k, 'BoundingBox');
    bbox = props(1).BoundingBox;
    x1 = floor(bbox(1)); y1 = floor(bbox(2));
    w = ceil(bbox(3)); h = ceil(bbox(4));
    x1 = max(1, x1); y1 = max(1, y1);
    x2 = min(size(mask_k,2), x1+w-1);
    y2 = min(size(mask_k,1), y1+h-1);
    sub_mask = mask_k(y1:y2, x1:x2);    
    % 滑动窗口检测是否存在 3×3 全为 true 的子块
    found_block = false;
    [sub_h, sub_w] = size(sub_mask);
    for i = 1:(sub_h - 2)
        for j = 1:(sub_w - 2)
            if all(all(sub_mask(i:i+2, j:j+2)))
                found_block = true;
                break;
            end
        end
        if found_block, break; end
    end
    if found_block
%         filtered_mask(CC.PixelIdxList{k}) = true;
        [rows, cols] = ind2sub(size(high_param_mask), CC.PixelIdxList{k});
        num_pixels = length(rows);
        spectra = zeros(num_pixels, length(indices));
        for idx = 1:num_pixels
            r = rows(idx);
            c = cols(idx);
            spectra(idx, :) = squeeze(hyper_new(r, c, indices));
        end
        mean_spectrum(k,:) = mean(spectra, 1);
        sad(k) = spectral_angle_distance(mean_spectrum(k,:), spec);
        if sad(k) < 0.15
            filtered_mask(CC.PixelIdxList{k}) = true;
            valid_region_idx(end+1) = k; 
%             figure;
%             plot(wavelengths, mean_spectrum(k,:), 'r', 'LineWidth', 1.5);
        end
    end
end
rgb_image = cat(3, hyper_new(:,:,1), hyper_new(:,:,44), hyper_new(:,:,223));
rgb_image = double(rgb_image);
for i = 1:3
    band = rgb_image(:,:,i);
    rgb_image(:,:,i) = (band - min(band(:))) / (max(band(:)) - min(band(:)));
end
highlight_mask = filtered_mask;
fig_final = figure; imshow(rgb_image); hold on;
boundaries = bwboundaries(highlight_mask);
for k = 1:length(boundaries)
    boundary = boundaries{k};
    plot(boundary(:,2), boundary(:,1), 'r', 'LineWidth', 1.5);
end
hold off;
exportgraphics(fig_final, fullfile(output_folder, [target_prefix '_boundaries.png']), 'Resolution', 300);

[rows, cols] = size(highlight_mask);
rgb = zeros(rows, cols, 3, 'uint8');
boundaries = bwboundaries(highlight_mask);
for k = 1:length(boundaries)
    boundary = boundaries{k};
%     for i = 1:size(boundary,1)
%         x = boundary(i,2);
%         y = boundary(i,1);
%         if x > 0 && x <= cols && y > 0 && y <= rows
%             rgb(y, x, 1) = 255;  % 红色通道
%         end
%     end
    for i = 1:(size(boundary,1)-1)
        pt1 = boundary(i, [2,1]);   % [x y]
        pt2 = boundary(i+1, [2,1]); % [x y]
        shape = [pt1 pt2];          % [x1 y1 x2 y2]
        rgb = insertShape(rgb, 'Line', shape, 'Color', 'red', 'LineWidth', 6);
    end
end
rgb_envi = permute(rgb, [2,1,3]);
enviwrite(rgb_envi, cols, rows, 3, fullfile(output_folder, target_prefix));  % 生成HDR和IMG文件
x=envi_x0+1;
y=envi_y0+1;
folder_path5 = 'I:\30N-65N\';
hdr_files = dir(fullfile(folder_path5, target_prefix,[target_prefix '_*_mtr3.hdr']));  % 匹配基础名称开头的HDR文件
hdr_file_1 = fullfile(hdr_files(1).folder, hdr_files(1).name);
fprintf('找到对应的HDR文件: %s\n', hdr_file_1);
fid = fopen(hdr_file_1, 'r');
map_info = '';
projection_info = '';
coordinate_system_string = '';

% 逐行读取文件并提取所需内容
while ~feof(fid)
    line = fgetl(fid);  % 读取一行
    if contains(line, 'map info')
        map_info = line;  % 读取map info
    elseif contains(line, 'projection info')
        projection_info = line;  % 读取projection info
    elseif contains(line, 'coordinate system string')
        coordinate_system_string = line;  % 读取coordinate system string
    end
end
fclose(fid);

 % 修改 map info 中的值
if ~isempty(map_info)
    % 找到 { 和 } 之间的内容
    start_idx = strfind(map_info, '{');
    end_idx = strfind(map_info, '}');
    if ~isempty(start_idx) && ~isempty(end_idx)
        % 提取 { 和 } 之间的内容
        inner_content = map_info(start_idx+1:end_idx-1);
        % 替换 1.0000, 1.0000 为 -116.0000, -55.0000
        str = sprintf('%.4f, %.4f', x, y);
        inner_content = regexprep(inner_content, '1\.0000,\s*1\.0000', str);
        % 重新构造 map info
        map_info = ['map info = {' inner_content '}'];
    end
end

% 读取生成的HDR文件并插入新的内容
hdr_file_2 = fullfile(output_folder, [target_prefix '.hdr']);
% 打开生成的HDR文件
fid2 = fopen(hdr_file_2, 'r+');
% 将文件内容读取到一个cell数组中
hdr_lines = {};
while ~feof(fid2)
    line = fgetl(fid2);
    hdr_lines{end+1} = line;  % 将每一行存储到cell数组
end
fclose(fid2);

% 在文件末尾插入新的信息
hdr_lines{end+1} = map_info;
hdr_lines{end+1} = projection_info;
hdr_lines{end+1} = coordinate_system_string;

% 将更新后的内容写回HDR文件
fid2 = fopen(hdr_file_2, 'w');
for j = 1:length(hdr_lines)
    fprintf(fid2, '%s\n', hdr_lines{j});
end
fclose(fid2);

fprintf('文件处理完成: %s\n\n', hdr_file_2);







