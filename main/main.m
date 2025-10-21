% 
% clc
% clear
% 
% mineral_to_params = containers.Map();
% mineral_to_params('hematite') = {'BD860_2'};     % 矿物需同时满足多个参数
% mineral_to_params('plagioclase') = {'R1300'};
% mineral_to_params('lcp') = {'LCPINDEX2','OLINDEX3'};mineral_to_params('hcp') = {'HCPINDEX2','OLINDEX3'};
% mineral_to_params('fe olivine') = {'OLINDEX3'};mineral_to_params('mg olivine') = {'OLINDEX3'};
% mineral_to_params('al smectite') = {'BD2210_2','BD1900_2'};
% mineral_to_params('kaolinite') = {'BD2165','BD2190','MIN2200'};
% mineral_to_params('illite muscovite') = {'BD2355','D2200','BD1400'};
% mineral_to_params('margarite') = {'BD2355','BD2190'};
% mineral_to_params('hydrated silica') = {'MIN2250','BD2250','BD1900r2'};
% mineral_to_params('fe smectite') = {'BD2290'};mineral_to_params('mg smectite') = {'BD2290'};mineral_to_params('fe smectite-1') = {'D2300'};mineral_to_params('mg smectite-1') = {'D2300'};
% mineral_to_params('epidote') = {'BD2355','D2300'};mineral_to_params('prehnite') = {'BD2355','D2300'};mineral_to_params('chlorite') = {'BD2355','D2300'};
% mineral_to_params('serpentine') = {'BD1400','D2300'};mineral_to_params('talc') = {'BD1400','D2300'};
% mineral_to_params('fe ca carbonate') = {'MIN2345_2537','CINDEX2'};
% mineral_to_params('mg carbonate') = {'MIN2295_2480','MIN2345_2537','BD2500_2'};
% mineral_to_params('analcime') = {'BD2500_2','BD1900r2'};
% mineral_to_params('alunite') = {'SINDEX2','BD2190','BD1750_2'};
% mineral_to_params('bassanite') = {'SINDEX2','BD1900_2'};
% mineral_to_params('poly hyd sulf') = {'SINDEX2','BD1900_2'};
% mineral_to_params('mono hyd sulf') = {'BD2100_2','SINDEX2'};
% mineral_to_params('gypsum') = {'BD2250','BD1750_2'};
% mineral_to_params('jarosite') = {'BD2265'};
% mineral_to_params('hydrox fe sulf') = {'BD2230','BD2100_2'};
% mineral_to_params('co2 ice') = {'BD1435'};
% mineral_to_params('h2o ice') = {'BD1500_2'};
% mineral_to_params('chloride') = {'IRR2'};
% 
% 
% mineral_to_peaks = containers.Map();
% % mineral_to_peaks('hematite') = 0.86;     % 矿物需同时满足多个参数
% % mineral_to_peaks('plagioclase') = 1.3;
% % mineral_to_peaks('lcp') = 0.9;mineral_to_peaks('hcp') = 1;
% % mineral_to_peaks('fe olivine') = 1.1;mineral_to_peaks('mg olivine') = 1.05;
% mineral_to_peaks('al smectite') = 2.2;
% mineral_to_peaks('kaolinite') = 2.19;
% mineral_to_peaks('illite muscovite') = [2.21,2.35];
% mineral_to_peaks('margarite') = [2.2,2.35];
% mineral_to_peaks('hydrated silica') = 2.21;
% mineral_to_peaks('fe smectite') = 2.3;mineral_to_peaks('mg smectite') = 2.3;
% mineral_to_peaks('epidote') = 2.35;mineral_to_peaks('prehnite') = 2.35;mineral_to_peaks('chlorite') = 2.35;
% mineral_to_peaks('serpentine') = [2.11,2.32];mineral_to_peaks('talc') = [2.32,2.4];
% mineral_to_peaks('fe ca carbonate') = [2.33,2.53];
% mineral_to_peaks('mg carbonate') = [2.32,2.52];
% mineral_to_peaks('analcime') = [1.79,2.53];
% mineral_to_peaks('alunite') = [1.77,2.17];
% mineral_to_peaks('bassanite') = [1.77,2.49];
% mineral_to_peaks('poly hyd sulf') = 1.93;
% mineral_to_peaks('mono hyd sulf') = [2.14,2.4];
% % mineral_to_peaks('gypsum') = {'BD2250','BD1750_2'};
% mineral_to_peaks('jarosite') = 2.26;
% mineral_to_peaks('hydrox fe sulf') = 2.23;
% % mineral_to_peaks('co2 ice') = {'BD1435'};
% % mineral_to_peaks('h2o ice') = {'BD1500_2'};
% % mineral_to_peaks('chloride') = {'IRR2'};
% 
% 
% addpath(genpath('/home/kt22/Mars/global'));
% load('F:\Mars-global\2025\global\crism_lib_new.mat');
% 
% 
% % %-------0-17N---------
% % folder_path1 = '/data1/kt22/Mars_CRISM/0-17N/output/match/';
% % folder_path2 = '/data1/kt22/Mars_CRISM/0-17N/output/';
% % folder_path3 = '/data1/kt22/Mars_CRISM/0-17N/output/';
% % folder_path4 = '/data1/kt22/Mars_CRISM/0-17N/output/';
% % excel_path = '/data1/kt22/Mars_CRISM/0-17N/output/match/0-17N.xlsx';
% % savemat_path = '/home/kt22/Mars/global/0327/0416/0-17N/017Results.mat';
% % savepng_path = '/home/kt22/Mars/global/0327/0416/0-17N/';
% % writeexcel_path = '/home/kt22/Mars/global/0327/0416/0-17N/017Results.xlsx';
% 
% %-------17N-30N---------
% folder_path1 = '/data1/kt22/Mars_CRISM/17N-30N/output/match/';
% folder_path2 = '/data1/kt22/Mars_CRISM/17N-30N/output/';
% folder_path3 = '/data1/kt22/Mars_CRISM/17N-30N/output/';
% folder_path4 = '/data1/kt22/Mars_CRISM/17N-30N/output/';
% excel_path = '/data1/kt22/Mars_CRISM/17N-30N/output/match/17N-30N.xlsx';
% savemat_path = '/data1/kt22/Mars_CRISM/result/0424/17N-30N/1730Results.mat';
% savepng_path = '/data1/kt22/Mars_CRISM/result/0424/17N-30N/';
% writeexcel_path = '/data1/kt22/Mars_CRISM/result/0424/17N-30N/1730Results.xlsx';
% % savemat_path = '/home/kt22/Mars/global/0327/0416/tw3/tw3Results.mat';
% % savepng_path = '/home/kt22/Mars/global/0327/0416/tw3/';
% % writeexcel_path = '/home/kt22/Mars/global/0327/0416/tw3/tw3Results.xlsx';
% 
% % %-------30S-0---------
% % folder_path1 = '/data1/kt22/Mars_CRISM/30S-0/output/match/';
% % folder_path2 = '/data1/kt22/Mars_CRISM/30S-0/output/';
% % folder_path3 = '/data1/kt22/Mars_CRISM/30S-0/output/';
% % folder_path4 = '/data1/kt22/Mars_CRISM/30S-0/output/';
% % excel_path = '/data1/kt22/Mars_CRISM/30S-0/output/match/30S-0.xlsx';
% % savemat_path = '/home/kt22/Mars/global/0327/0416/30S-0/300Results.mat';
% % savepng_path = '/home/kt22/Mars/global/0327/0416/30S-0/';
% % writeexcel_path = '/home/kt22/Mars/global/0327/0416/30S-0/300Results.xlsx';
% folder_path1 = 'I:\30S-0\output\match\';
% folder_path2 = 'I:\30S-0\output\pre\';
% folder_path3 = 'I:\30S-0\output\unmixing\';
% folder_path4 = 'I:\30S-0\output\spectral\';
% excel_path = 'I:\30S-0\output\30S-0.xlsx';
% 
% % %-------65S-30S---------
% % folder_path1 = '/data1/kt22/Mars_CRISM/65S-30S/output/match/';
% % folder_path2 = '/data1/kt22/Mars_CRISM/65S-30S/output/';
% % folder_path3 = '/data1/kt22/Mars_CRISM/65S-30S/output/';
% % folder_path4 = '/data1/kt22/Mars_CRISM/65S-30S/output/';
% % excel_path = '/data1/kt22/Mars_CRISM/65S-30S/output/match/65S-30S.xlsx';
% % savemat_path = '/home/kt22/Mars/global/0327/0416/65S-30S/6530Results.mat';
% % savepng_path = '/home/kt22/Mars/global/0327/0416/65S-30S/';
% % writeexcel_path = '/home/kt22/Mars/global/0327/0416/65S-30S/6530Results.xlsx';
% 
% % %-------30N-65N---------
% % folder_path1 = '/data1/kt22/Mars_CRISM/30N-65N/output/match/';
% % folder_path2 = '/data1/kt22/Mars_CRISM/30N-65N/output/';
% % folder_path3 = '/data1/kt22/Mars_CRISM/30N-65N/output/';
% % folder_path4 = '/data1/kt22/Mars_CRISM/30N-65N/output/';
% % excel_path = '/data1/kt22/Mars_CRISM/30N-65N/output/match/30N-65N.xlsx';
% % savemat_path = '/home/kt22/Mars/global/0327/0416/30N-65N/3065Results.mat';
% % savepng_path = '/home/kt22/Mars/global/0327/0416/30N-65N/';
% % writeexcel_path = '/home/kt22/Mars/global/0327/0416/30N-65N/3065Results.xlsx';
% 
% % %-------65N-90N---------
% % folder_path1 = '/data1/kt22/Mars_CRISM/65N-90N/output/match/';
% % folder_path2 = '/data1/kt22/Mars_CRISM/65N-90N/output/';
% % folder_path3 = '/data1/kt22/Mars_CRISM/65N-90N/output/';
% % folder_path4 = '/data1/kt22/Mars_CRISM/65N-90N/output/';
% % excel_path = '/data1/kt22/Mars_CRISM/65N-90N/output/match/65N-90N.xlsx';
% % savemat_path = '/home/kt22/Mars/global/0327/0416/65N-90N/6590Results.mat';
% % savepng_path = '/home/kt22/Mars/global/0327/0416/65N-90N/';
% % writeexcel_path = '/home/kt22/Mars/global/0327/0416/65N-90N/6590Results.xlsx';
% 
% 
% % %-------MICA---------
% % folder_path1 = '/data1/kt22/Mars_CRISM/MICA/match/';
% % folder_path2 = '/data1/kt22/Mars_CRISM/MICA/pre/';
% % folder_path3 = '/data1/kt22/Mars_CRISM/MICA/unmixing/';
% % folder_path4 = '/data1/kt22/Mars_CRISM/MICA/spectral/';
% % excel_path = '/data1/kt22/Mars_CRISM/MICA/MICA.xlsx';
% % savemat_path = '/home/kt22/Mars/global/0327/0416/MICA/MICAResults.mat';
% % savepng_path = '/home/kt22/Mars/global/0327/0416/MICA/';
% % writeexcel_path = '/home/kt22/Mars/global/0327/0416/MICA/MICAResults.xlsx';
% 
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
% 
% % 示例数据（替换为您的实际数据）
% data=ID_data;
% % data=data_GT1730;
% for m=819%1:size(data,2)
% % for m=1:size(data,1)
%     i=data(m);i=m;
%     ID=cell2mat(ID_data(i));
%     load([folder_path1,ID(1:11), '_fullmatch.mat']);
%     load([folder_path3,ID(1:11), '_unmixing.mat']);
%     load([folder_path2,ID(1:11), '_pre.mat']);
%     load([folder_path4,ID(1:11), '_spectral.mat']);
%     disp(ID(1:11));
%     new_lib = fullmatch(1).new_lib;temp1=new_lib(32).spec_new;temp1=reshape(temp1,size(new_lib(31).spec_new,1),1);new_lib(32).spec_new=temp1;
%     wavelengths=fullmatch(1).wave;wavelengths=wavelengths(77:end);
% 
%     all_wave=lib_spec(2).wavelength;
%     all_wave(delete_band)=[];
%     [~, indices] = ismember(wavelengths, all_wave);
% 
% %     num=size(fullmatch,2);
%     [n_rows, n_cols, num] = size(abd); %n = n_rows * n_cols;
%     fields = fieldnames(spectral_images); 
%     priority_fields = {'BD860_2', 'R1300', 'OLINDEX3', 'LCPINDEX2','HCPINDEX2','BD2210_2', 'BD1900_2', 'BD2165', 'BD2190', ...
%             'MIN2200', 'BD2355', 'D2200', 'BD1400', 'MIN2250', 'BD2250', 'BD1900r2', 'BD2290', 'D2300', 'BD2500_2', 'IRR2', 'MIN2345_2537', ...
%             'CINDEX2', 'MIN2295_2480', 'SINDEX2', 'BD2100_2', 'BD2265', 'BD1750_2', 'BD2230', 'BD1435', 'BD1500_2'};
%     num_fields = numel(priority_fields);
% 
%     r_values = zeros(num_fields, num);
%     p_values = zeros(num_fields, num);
%     r_weighted_values = zeros(num_fields, num);
%     all_results={'', '', ''};
%     Results(m).ID = ID;
%     Results(m).wavelengths = wavelengths;
%     Results(m).matches = struct();
% 
%     for k=1:num
%         abundance = abd(:,:,k);abundance_1 = abundance(:);   % 获取丰度数据和光谱参数
% 
% %         fig = figure('Visible', 'off'); 
% %         p1 = imshow(abundance, [0 1]);       
% %         colormap("jet"); colorbar;
% %         set(gca, 'Position', [0.05, 0.05, 0.85, 0.85]); 
% %         title_str = [ID(1:11),'-',num2str(k)];
% %         name1 = [savepng_path,title_str,'.png'];
% %         saveas(fig, name1);
% %         close(fig);
% 
%         valid_mask = (abundance_1 >= 0.001);
%         abundance_filtered = abundance_1(valid_mask);
%         Results(m).matches(k).minerals = struct();
%         valid_params = {};
% 
%         for s = 1:num_fields
%             field_name = priority_fields{s};  % 获取当前字段名称
%             spectral_param = spectral_images.(field_name);  % 取出当前光谱参数
%             spectral_param_1 = spectral_param(:);  % 展平为列向量
%             spectral_param_filtered = spectral_param_1(valid_mask);
%             % 计算相关系数
%             [r_matrix, p_matrix] = corrcoef(spectral_param_filtered, abundance_filtered);
%             r_values(s, k) = r_matrix(2);
%             % 计算加权相关系数
%             weights = abundance_filtered / max(abundance_filtered);  % 归一化权重
%             x_weighted_mean = sum(weights .* spectral_param_filtered) / sum(weights);
%             y_weighted_mean = sum(weights .* abundance_filtered) / sum(weights);
%             nom = sum(weights .* (spectral_param_filtered - x_weighted_mean) .* (abundance_filtered - y_weighted_mean));
%             denom = sqrt(sum(weights .* (spectral_param_filtered - x_weighted_mean).^2) * sum(weights .* (abundance_filtered - y_weighted_mean).^2));
%             r_weighted_values(s, k) = nom / denom;
% 
%             if (r_weighted_values(s, k) > 0)
%                 valid_params{end+1} = field_name;
% %                 if strcmp('MIN2345_2537',field_name)
% %                     plot_spectral_abundance_correlation(spectral_param_filtered, abundance_filtered, 1);
% %                 end
%             end
%             
%         end
% 
% %         result_table = table(priority_fields', r_values(:,k), r_weighted_values(:,k), 'VariableNames', {'Field', 'Correlation', 'Weighted_Correlation'});
% %         result_table = sortrows(result_table, 'Weighted_Correlation', 'descend');
% %         result_cell = [result_table.Properties.VariableNames; table2cell(result_table)];
% %         header = {sprintf('Abundance Map: %d', k), '', ''};
% %         all_results = [all_results; header; result_cell; {'', '', ''}];
% 
% 
%         % 精确筛选：检查矿物必需参数是否全部在valid_params中
%         final_candidates = {};
%         minerals = keys(mineral_to_params);  % 获取所有矿物名称
%         for i = 1:length(minerals)
%             mineral = minerals{i};
%             required_params = mineral_to_params(mineral);  % 获取该矿物的必需参数
%             % 检查所有必需参数是否都在有效参数列表中
%             is_all_required = all(ismember(required_params, valid_params));
%             if is_all_required
%                 final_candidates{end+1} = mineral;
%             end
%         end
% 
%         SAD1 = zeros(length(final_candidates),1);SAD2 = zeros(length(final_candidates),1);SAD3 = zeros(length(final_candidates),1);
%         best_mineral={};
%         for mineral_idx = 1:length(final_candidates)
%             mineral = final_candidates{mineral_idx};
%             required_params = mineral_to_params(mineral);  % 获取该矿物的必需参数
% 
%             % 初始化高丰度区域的掩码
%             abundance_thresh = prctile(abundance_filtered, 90);
%             window_size = 5;
%             filter_kernel = ones(window_size, window_size) / (window_size^2);
%             abundance_smooth = conv2(abundance, filter_kernel, 'same');
%             high_param_mask = (abundance_smooth > abundance_thresh);
%             
%             % 遍历每个必需参数，找到同时满足多个参数的高参数区域  % 高丰度 & 高参数区域
%             for param_idx = 1:length(required_params)
%                 param_name = required_params{param_idx};
%                 spectral_param = spectral_images.(param_name);  % 获取当前参数
%                 spectral_param_1 = spectral_param(:);  % 展平为列向量
%                 spectral_param_filtered = spectral_param_1(valid_mask);
%                 param_thresh = prctile(spectral_param_filtered(:), 90);  % 设置参数的阈值（例如90百分位）
%                 parameter_smooth = conv2(spectral_param, filter_kernel, 'same');
%                 high_param_mask = high_param_mask & (parameter_smooth > param_thresh);  % 逻辑与操作
%             end
% 
%             % 找到高参数区域的中心位置
%             [row_idx, col_idx] = find(high_param_mask);
%             if isempty(row_idx)
%                 SAD1(mineral_idx) = 999;SAD2(mineral_idx) = 999;SAD3(mineral_idx) = 999;
%                 Results(m).matches(k).minerals(mineral_idx).high_param_mask = high_param_mask;
%                 Results(m).matches(k).minerals(mineral_idx).mineral_name = mineral;
%                 Results(m).matches(k).minerals(mineral_idx).SAD1 = 999;Results(m).matches(k).minerals(mineral_idx).SAD2 = 999;%Results(m).matches(k).minerals(mineral_idx).SAD3 = 999;
%                 continue;  % 如果没有高参数区域，跳过该矿物
%             end
%             CC = bwconncomp(high_param_mask);
%             numPixels = cellfun(@numel, CC.PixelIdxList);
%             [~, maxIdx] = max(numPixels);
%             best_region_mask = false(size(high_param_mask)); % 最大连通区域
%             best_region_mask(CC.PixelIdxList{maxIdx}) = true;
% 
%             first_param_name = required_params{1};
%             first_spectral_param = spectral_images.(first_param_name);
%             parameter_smooth = conv2(first_spectral_param, filter_kernel, 'same');
%             parameter_smooth(~best_region_mask) = -inf;
%             [max_val, max_idx] = max(parameter_smooth(:));  %参数均值最高的 5×5 区域
%             [row_best, col_best] = ind2sub(size(parameter_smooth), max_idx);
%             half_w = floor(window_size / 2);
%             
%             row_range = max(1, row_best-half_w) : min(size(hyper_new,1), row_best+half_w);
%             col_range = max(1, col_best-half_w) : min(size(hyper_new,2), col_best+half_w);
%             spectra_selected = hyper_new(row_range, col_range, indices);
%             average_spectrum = squeeze(mean(mean(spectra_selected, 1), 2)); % 平均光谱
% 
%             % 选择同一列左右20列中参数较小的区域作为分母
%             col_params = [];
%             col_half_w = 30;
%             col_range = max(1, col_best - col_half_w) : min(size(spectral_param, 2), col_best + col_half_w);
%             for param_idx = 1:length(priority_fields)
%                 param_name = priority_fields{param_idx};
%                 spectral_param = spectral_images.(param_name);
%                 parameter_smooth = conv2(spectral_param, filter_kernel, 'same');
%                 tmp_param = parameter_smooth(:, col_range);  % size: [rows, multiple_cols]
%                 col_params(:, param_idx) = tmp_param(:);     % flatten as a column vector
%             end
%             median_params = median(col_params, 1);
%             std_params = std(col_params, 0, 1);
%             threshold_params = median_params + 1.5 * std_params;
%             valid_pixels = all(col_params < threshold_params, 2);
% %             mask = col_params < threshold_params;
% %             valid_pixels = find((mask(:,7) | mask(:,16)) & all(mask(:, [25, 8, 12, 26, 28, 29, 34, 40]), 2));
%             % 映射到原图像的行列
%             % 最佳像元的选择是所有候选行列的中位数光谱
%             [total_rows, total_cols] = size(spectral_param);
%             [row_grid, col_grid] = ndgrid(1:total_rows, col_range);
%             row_list = row_grid(:);
%             col_list = col_grid(:);
% 
%             candidate_indices = find(valid_pixels);
%             if isempty(candidate_indices)
%                 all_spectra = zeros(length(row_list), length(indices));
%                 for ii = 1:length(row_list)
%                     r = row_list(ii);
%                     c = col_list(ii);
%                     all_spectra(ii, :) = squeeze(hyper_new(r, c, indices));
%                 end
%                 median_spectrum = median(all_spectra, 1);
% %                 reference = ones(1, size(all_spectra, 2));median_spectrum = reference;
%                 spec_sam_2 = zeros(length(row_list), 1);
%                 for ii = 1:length(row_list)
% %                     spec_sam(ii) = spectral_angle(median_spectrum, all_spectra(ii, :));
%                     spec_sam_2(ii) = sum(abs(diff(all_spectra(ii, :))));
%                 end
% %                 [~, best_idx] = min(spec_sam);
% %                 [~, best_idx] = min(abs(spec_sam - median(spec_sam)));
%                 [~, best_idx] = min(spec_sam_2);
%                 row_numerator = row_list(best_idx);
%                 col_numerator = col_list(best_idx);
%             else
%                 all_spectra = zeros(length(candidate_indices), length(indices));
%                 for ii = 1:length(candidate_indices)
%                     r = row_list(candidate_indices(ii));
%                     c = col_list(candidate_indices(ii));
%                     all_spectra(ii, :) = squeeze(hyper_new(r, c, indices));
%                 end
%                 median_spectrum = median(all_spectra, 1);
% %                 reference = ones(1, size(all_spectra, 2));median_spectrum = reference;
%                 spec_sam_2 = zeros(length(candidate_indices), 1);
%                 for ii = 1:length(candidate_indices)
% %                     spec_sam(ii) = spectral_angle(median_spectrum, all_spectra(ii, :));
%                     spec_sam_2(ii) = sum(abs(diff(all_spectra(ii, :))));
%                     
%                 end
%                 [~, best_idx] = min(spec_sam_2);
% %                 [~, best_idx] = min(abs(spec_sam - median(spec_sam)));
%                 row_numerator = row_list(candidate_indices(best_idx));
%                 col_numerator = col_list(candidate_indices(best_idx));
%             end
%             
%             
%             
% 
% %             if sum(valid_pixels) == 1
% %                 row_numerator = find(valid_pixels);
% %             elseif sum(valid_pixels) == 0
% %                 diff = abs(col_params - threshold_params);  % 计算每个像元与阈值的差异
% %                 [~, row_numerator] = min(sum(diff, 2));  % 选择差异最小的行号
% %             else
% %                 candidate_indices = find(valid_pixels);  % 获取所有候选行号
% %                 spec_sam=zeros(length(candidate_indices),1);
% %                 for ii=1:length(candidate_indices)
% %                     spec_sam(ii) = spectral_angle(average_spectrum,squeeze(hyper_new(candidate_indices(ii), col_best, indices)));
% %                 end
% %                 median_spec_sam=median(spec_sam);
% %                 kk = find(abs(spec_sam-median_spec_sam)<0.001);
% %                 row_numerator = candidate_indices(kk(1));
% %             end
%             row_range_min = max(1, row_numerator - half_w) : min(size(hyper_new, 1), row_numerator + half_w);
%             col_range_min = max(1, col_numerator - half_w) : min(size(hyper_new, 2), col_numerator + half_w);
%             spectra_min = hyper_new(row_range_min, col_range_min, indices);
%             average_spectrum_min = squeeze(mean(mean(spectra_min, 1), 2)); % 最小参数区域的平均光谱
% 
% 
%             window_size = 7;  % 窗口大小（必须是奇数）
%             poly_order = 2;   % 多项式阶数
%             average_spectrum_smooth = sgolayfilt(average_spectrum, poly_order, window_size);
%             average_spectrum_min_smooth = sgolayfilt(average_spectrum_min, poly_order, window_size);
% 
%             % 计算比值光谱
%             ratio_spectrum = average_spectrum ./ average_spectrum_min;
%             median_spectrum=median_spectrum';
% %             ratio_spectrum = average_spectrum ./ median_spectrum;
%             ratio_spectrum_smooth = sgolayfilt(ratio_spectrum, poly_order, window_size);
% 
%             % 与光谱库比较
%             if strcmp(mineral,'fe smectite-1')
%                 mineral='fe smectite';
%             end
%             if strcmp(mineral,'mg smectite-1')
%                 mineral='mg smectite';
%             end
%             pos=find(strcmp({new_lib.name}, mineral));
%             lib_ratio = new_lib(pos).ratio;lib_ratio=lib_ratio(77:end);
%             SAD1(mineral_idx) = spectral_angle(lib_ratio, ratio_spectrum_smooth);
%             lib_spectrum = new_lib(pos).spec_new;lib_spectrum=lib_spectrum(77:end);
%             SAD2(mineral_idx) = spectral_angle(lib_spectrum, average_spectrum_smooth);
% %             SAD3(mineral_idx) = spectral_angle(ratio_spectrum_smooth, average_spectrum_smooth);
% %             logic = match(wavelengths, ratio_spectrum_smooth, average_spectrum_smooth, mineral, new_lib,SAD1(mineral_idx),SAD2(mineral_idx));
%             
%             % 存储结果
%             max_row1 = row_best - envi_y0;max_col1= col_best - envi_x0;
%             row_numerator1=row_numerator- envi_y0;
%             col_numerator1=col_numerator - envi_x0;
%             Results(m).matches(k).minerals(mineral_idx).high_param_mask = high_param_mask;
%             Results(m).matches(k).minerals(mineral_idx).mineral_name = mineral;
% %             Results(m).matches(k).minerals(mineral_idx).logic = logic;
%             Results(m).matches(k).minerals(mineral_idx).SAD1 = SAD1(mineral_idx);
%             Results(m).matches(k).minerals(mineral_idx).SAD2 = SAD2(mineral_idx);
% %             Results(m).matches(k).minerals(mineral_idx).specname = name;
% %             Results(m).matches(k).minerals(mineral_idx).SAD3 = SAD3(mineral_idx);
%             Results(m).matches(k).minerals(mineral_idx).row_best = row_best;
%             Results(m).matches(k).minerals(mineral_idx).col_best = col_best;
%             Results(m).matches(k).minerals(mineral_idx).row_best_envi=max_row1;
%             Results(m).matches(k).minerals(mineral_idx).col_best_envi=max_col1;            
%             Results(m).matches(k).minerals(mineral_idx).average_spectrum = average_spectrum;
%             Results(m).matches(k).minerals(mineral_idx).average_spectrum_smooth = average_spectrum_smooth;
%             Results(m).matches(k).minerals(mineral_idx).valid_pixels = valid_pixels;
%             Results(m).matches(k).minerals(mineral_idx).row_numerator = row_numerator;
%             Results(m).matches(k).minerals(mineral_idx).col_numerator = col_numerator;
%             Results(m).matches(k).minerals(mineral_idx).row_numerator_envi=row_numerator1;
%             Results(m).matches(k).minerals(mineral_idx).col_numerator_envi=col_numerator1;
%             Results(m).matches(k).minerals(mineral_idx).median_spectrum = median_spectrum;
%             Results(m).matches(k).minerals(mineral_idx).average_spectrum_min = average_spectrum_min;
%             Results(m).matches(k).minerals(mineral_idx).average_spectrum_min_smooth = average_spectrum_min_smooth;
%             Results(m).matches(k).minerals(mineral_idx).ratio_spectrum = ratio_spectrum;
%             Results(m).matches(k).minerals(mineral_idx).ratio_spectrum_smooth=ratio_spectrum_smooth;
% 
% %             is_name_valid = ismember(mineral, {'hematite','plagioclase','lcp','hcp','fe olivine','mg olivine','gypsum','co2 ice','h2o ice','chloride'});
% %             if SAD1(mineral_idx) < 0.05
% %                if is_name_valid 
% %                    best_mineral{end+1}= mineral;
% %                else 
% %                    [absorption1,absorption_positions1,BD1,width,width_S,width_L,kuan] = peak(wavelengths,ratio_spectrum_smooth,0,0);                   
% %                    [absorption2,absorption_positions1,BD2,width,width_S,width_L,kuan] = peak(wavelengths,average_spectrum_smooth,0,0);
% %                    valid_indices = BD1 >= 0.001;
% %                    BD1 = BD1(valid_indices);
% %                    BD_thresh = prctile(BD1, 30);
% %                    absorption1=absorption1(absorption1>BD_thresh);
% %                    required_peaks = mineral_to_peaks(mineral);
% %                    n=0;  % 初始假设所有参数都满足条件
% %                    for i = 1:length(required_peaks)
% %                        valid_range = [required_peaks(i) - 0.02, required_peaks(i) + 0.02];  % 有效范围
% %                        if any(absorption1 >= valid_range(1) & absorption1 <= valid_range(2))
% %                            n=n+1;
% %                        end
% %                        if n==length(required_peaks)
% %                            best_mineral{end+1}= mineral;
% %                        end
% %                    end
% %                end
% %             end
%         end
% % 
% %         [min_sad, idx] = min(SAD1);
% %         Results(m).matches(k).mineral_idx=idx;
% %         Results(m).matches(k).wavelengths=wavelengths;
% %         if SAD1(idx)==999 || isempty(best_mineral)
% %             Results(m).matches(k).best_mineral={'soil'};
% %         else
% %             Results(m).matches(k).best_mineral=best_mineral;
% %         end
%         Results(m).matches(k).valid_params=valid_params;
% 
%     end
% %     writecell(all_results, excel_filename, 'Sheet', ID(1:11), 'Range', 'A1');
% 
% end
% % save(savemat_path, 'Results');


%% 判断
for i = 819%1:length(Results)
    ID=Results(i).ID;row_data = {ID};  % 第一个单元写 ID
    load([folder_path1,ID(1:11), '_fullmatch.mat']);disp([ID(1:11),'-match']);
    new_lib = fullmatch(1).new_lib;wavelengths=fullmatch(1).wave;wavelengths=wavelengths(77:end);

    for j = 1:length(Results(i).matches)
        minerals_in_match = Results(i).matches(j).minerals;       
        for k = 1:length(minerals_in_match)
            if minerals_in_match(k).SAD1==999
                continue;
            end
            spec_average = minerals_in_match(k).average_spectrum_smooth;
            spec = minerals_in_match(k).ratio_spectrum_smooth;
            pos=find(strcmp({new_lib.name}, minerals_in_match(k).mineral_name));
            logic_1=false;
            SAD_1=zeros(31,1);SAD_2=zeros(31,1);s_SAD_1=zeros(31,1);s_SAD_2=zeros(31,1);sim_scores = zeros(31, 1);cor_part = zeros(31, 1);
            for ii=1:31
                lib_ratio = new_lib(ii).ratio;lib_ratio=lib_ratio(77:end);
%                 SAD_1(ii) = spectral_angle(lib_ratio,spec);
                SAD_1(ii) = corr(lib_ratio,spec);
                [~, left3] = min(abs(wavelengths - 2.1));
                lib_ratio_enhance = lib_ratio.^3;spec_enhance=spec.^3;
%                 a=spectral_angle(lib_ratio_enhance(left3:end),spec_enhance(left3:end));
%                 b=spectral_angle(lib_ratio_enhance(1:left3),spec_enhance(1:left3));
                a=corr(lib_ratio_enhance(left3:end),spec_enhance(left3:end));
                b=corr(lib_ratio_enhance(1:left3),spec_enhance(1:left3));
                s_SAD_1(ii)=0.8*a+0.2*b;
                lib_spectrum = new_lib(ii).spec_new;lib_spectrum=lib_spectrum(77:end);
%                 SAD_2(ii) = spectral_angle(lib_spectrum,spec_average);
                SAD_2(ii) = corr(lib_spectrum,spec_average);
                lib_spectrum_enhance = lib_spectrum.^3;spec_average_enhance=spec_average.^3;
%                 c=spectral_angle(lib_spectrum_enhance(left3:end),spec_average_enhance(left3:end));
%                 d=spectral_angle(lib_spectrum_enhance(1:left3),spec_average_enhance(1:left3));
                c=corr(lib_spectrum_enhance(left3:end),spec_average_enhance(left3:end));
                d=corr(lib_spectrum_enhance(1:left3),spec_average_enhance(1:left3));
                s_SAD_2(ii) = 0.8*c+0.2*d;
                cor_part(ii)=corr(lib_ratio(left3:end),spec(left3:end));
            end
            cor1=s_SAD_1(pos);cor2=SAD_1(pos);cor3=cor_part(pos);

            %%%%%%%%%%%%%%%%%%%%%%%%
%             [end_sam_rank,sam_index1] = sort(SAD_1);
%             [s_end_sam_rank,sam_index2] = sort(s_SAD_1);
%             A=SAD_1(pos)-end_sam_rank(1);B=s_SAD_1(pos)-s_end_sam_rank(1);
            rank_1 = find(sort(SAD_1, 'ascend') == SAD_1(pos), 1);
            s_rank_1 = find(sort(s_SAD_1, 'ascend') == s_SAD_1(pos), 1);

%             [end_sam_rank2,sam_index3] = sort(SAD_2);
%             [s_end_sam_rank2,sam_index4] = sort(s_SAD_2);
%             C=SAD_2(pos)-end_sam_rank2(1);D=s_SAD_2(pos)-s_end_sam_rank2(1);
            rank_2 = find(sort(SAD_2, 'ascend') == SAD_2(pos), 1);
            s_rank_2 = find(sort(s_SAD_2, 'ascend') == s_SAD_2(pos), 1);
            
            [logic_ratio, logic_spec] = match_1_1(wavelengths, spec, spec_average, minerals_in_match(k).mineral_name, new_lib);
            logic_2= (logic_ratio || logic_spec);
            if logic_2                
                if (SAD_1(pos)>0.8 && s_SAD_1(pos)>0.75) || (SAD_2(pos)>0.8 && s_SAD_2(pos)>0.75)%(s_SAD_1(pos)-s_end_sam_rank(1)<0.005) %&& (ismember(SAD_1(pos), mink(SAD_1, 5)))) %|| ismember(s_SAD_1(pos), mink(s_SAD_1, 5)))
                    logic_1=true;
                end
                if (s_SAD_1(pos)>0.84 && SAD_1(pos)>-0.1) || (s_SAD_2(pos)>0.84 && SAD_2(pos)>-0.1)
                    logic_1=true;
                end
                
            end

            Results(i).matches(j).minerals(k).logic_1=logic_1;
            Results(i).matches(j).minerals(k).logic_2=logic_2;
            Results(i).matches(j).minerals(k).logic_ratio=logic_ratio;
            Results(i).matches(j).minerals(k).logic_spec=logic_spec;            
            Results(i).matches(j).minerals(k).SAD_1=SAD_1;
            Results(i).matches(j).minerals(k).s_SAD_1=s_SAD_1;
            Results(i).matches(j).minerals(k).SAD_2=SAD_2;
            Results(i).matches(j).minerals(k).s_SAD_2=s_SAD_2;
            Results(i).matches(j).minerals(k).rank_1 = rank_1;
            Results(i).matches(j).minerals(k).s_rank_1 = s_rank_1;
            Results(i).matches(j).minerals(k).rank_2=rank_2;
            Results(i).matches(j).minerals(k).s_rank_2=s_rank_2;
%             Results(i).matches(j).minerals(k).A=A;
%             Results(i).matches(j).minerals(k).B=B;
%             Results(i).matches(j).minerals(k).C=C;
%             Results(i).matches(j).minerals(k).D=D;
        end
    end
end
save(savemat_path, 'Results');

header = {'ID', 'name', 'logic_2','logic_1', 'full_cor_ratio', 'part_cor_ratio', 'full_cor_spec', 'part_cor_spec','i','j','k', 'logic_ratio','logic_spec'};
all_rows = cell(1, length(header));
all_rows(1, :) = header;  % 添加表头
row_idx = 2;  % 从第2行开始写数据
for i = 1:length(Results)
    ID=Results(i).ID;
%     if i==3 || i==9 || i==17 || i==22
%         continue;
%     end
    for j = 1:length(Results(i).matches)
        minerals_in_match = Results(i).matches(j).minerals;       
        for k = 1:length(minerals_in_match)
            if minerals_in_match(k).SAD1==999
                continue;
            end
            name=minerals_in_match(k).mineral_name;
            logic_ratio=minerals_in_match(k).logic_ratio;
            logic_spec=minerals_in_match(k).logic_spec;
            logic_2=minerals_in_match(k).logic_2;
            logic_1=minerals_in_match(k).logic_1;
            pos=find(strcmp({new_lib.name}, minerals_in_match(k).mineral_name));
            SAD_1=minerals_in_match(k).SAD_1;SAD_2=minerals_in_match(k).SAD_2;
            s_SAD_1=minerals_in_match(k).s_SAD_1;s_SAD_2=minerals_in_match(k).s_SAD_2;
            
            full_cor_ratio=SAD_1(pos);
            full_cor_spec=SAD_2(pos);
            part_cor_ratio=s_SAD_1(pos);
            part_cor_spec=s_SAD_2(pos);
            
            all_rows(row_idx, :) = {ID, name, logic_2,logic_1, full_cor_ratio, part_cor_ratio, full_cor_spec, part_cor_spec,i,j,k,logic_ratio,logic_spec};
            row_idx = row_idx + 1;
        end
    end
end
writecell(all_rows, writeexcel_path);



%% 出图
output_data = {};
for i = 1:length(Results)
    ID=Results(i).ID;row_data = {ID};  % 第一个单元写 ID
%     valid_names = {};
    for j = 1:length(Results(i).matches)
        minerals_in_match = Results(i).matches(j).minerals;
        for k = 1:length(minerals_in_match)
            if minerals_in_match(k).SAD1==999
                continue;
            end

            load([folder_path1,ID(1:11), '_fullmatch.mat']);
            new_lib = fullmatch(1).new_lib;wavelengths=fullmatch(1).wave;wavelengths=wavelengths(77:end);
            sad1=minerals_in_match(k).SAD1;sad2=minerals_in_match(k).SAD2;
            pos2=find(strcmp({new_lib.name}, minerals_in_match(k).mineral_name));
            reflection2 = minerals_in_match(k).average_spectrum_smooth;
            libspec= new_lib(pos2).spec_new;reflection5=libspec(77:end);
            reflection1 = minerals_in_match(k).average_spectrum_min;
            libsoil= new_lib(pos2).soil_spec_new;reflection4=libsoil(77:end);
            reflection3 = minerals_in_match(k).ratio_spectrum_smooth;
            lib_ratio = new_lib(pos2).ratio;reflection6 = lib_ratio(77:end);
            
            labels = [ID(1:11),'-',num2str(j),'-',num2str(k),'-',num2str(sad1),'-',num2str(sad2),'-',minerals_in_match(k).mineral_name];
            fig = figure('Visible', 'off', 'Units', 'inches', 'Position', [1, 1, 18, 9]);
            hold on;
            w = 0.25; % 宽度
            h = 0.36; % 高度
            gap_x = 0.05; % 横向间隔
            gap_y = 0; % 纵向间隔
            % 起始位置
            x1 = 0.06;
            x2 = x1 + w + gap_x;
            x3 = x2 + w + gap_x;
            y1 = 0.55; % 第一行
            y2 = y1 - h - gap_y; % 第二行
            % 子图位置
            pos1 = [x1, y1, w, h]; % 图1
            pos2 = [x2, y1, w, h]; % 图2
            pos3 = [x3, y1, w, h]; % 图3
            pos4 = [x1, y2, w, h]; % 图4
            pos5 = [x2, y2, w, h]; % 图5
            pos6 = [x3, y2, w, h]; % 图6
            % ========== 子图1 ==========
            subplot('Position', pos1);
            plot(wavelengths, reflection1, 'k', 'LineWidth', 1.5);
            ylabel('CRISM I/F');
            title(labels);
            ylim([min(reflection1)-0.005, max(reflection1)+0.005]);
            xlim([min(wavelengths), max(wavelengths)]);
            xticks(1:0.1:2.6);
            grid on;
            set(gca, 'XTickLabel', []); % 隐藏 x 轴标签
            
            % ========== 子图2 ==========
            subplot('Position', pos2);
            plot(wavelengths, reflection2, 'r', 'LineWidth', 1.5);
            ylabel('soil I/F');
            ylim([min(reflection2)-0.005, max(reflection2)+0.005]);
            xlim([min(wavelengths), max(wavelengths)]);
            xticks(1:0.1:2.6);
            grid on;
            set(gca, 'XTickLabel', []); % 隐藏 x 轴标签
            
            % ========== 子图3 ==========
            subplot('Position', pos3);
            plot(wavelengths, reflection3, 'b', 'LineWidth', 1.5);
            ylabel('ratio CRISM I/F');
            ylim([min(reflection3)-0.005, max(reflection3)+0.005]);
            xlim([min(wavelengths), max(wavelengths)]);
            xticks(1:0.1:2.6);
            grid on;
            set(gca, 'XTickLabel', []); % 隐藏 x 轴标签
            
            % ========== 子图4 ==========
            subplot('Position', pos4);
            plot(wavelengths, reflection4, 'k', 'LineWidth', 1.5);
            ylabel('lib reflectance');
            xlabel('Wavelength (µm)');
            ylim([min(reflection4)-0.005, max(reflection4)+0.005]);
            xlim([min(wavelengths), max(wavelengths)]);
            xticks(1:0.1:2.6);
            grid on;
            
            % ========== 子图5 ==========
            subplot('Position', pos5);
            plot(wavelengths, reflection5, 'r', 'LineWidth', 1.5);
            ylabel('lib reflectance');
            xlabel('Wavelength (µm)');
            ylim([min(reflection5)-0.005, max(reflection5)+0.005]);
            xlim([min(wavelengths), max(wavelengths)]);
            xticks(1:0.1:2.6);
            grid on;
            
            % ========== 子图6 ==========
            subplot('Position', pos6);
            plot(wavelengths, reflection6, 'b', 'LineWidth', 1.5);
            ylabel('lib reflectance');
            xlabel('Wavelength (µm)');
            ylim([min(reflection6)-0.005, max(reflection6)+0.005]);
            xlim([min(wavelengths), max(wavelengths)]);
            xticks(1:0.1:2.6);
            grid on;
            
            % 设置标题和保存路径
            title_str = [ID(1:11),'-',num2str(j),'-',num2str(k),'-',minerals_in_match(k).mineral_name];
            save_path = [savepng_path, title_str, '.png'];
            saveas(gcf, save_path); % 保存为 PNG 文件
            close(fig);
        end
    end
end


