function [logic, logic_spec,absorption_positions1,absorption_positions_1,absorption_average,absorption_average_1] = match_1_1(wavelengths, spec, spec_average, mineral, new_lib)
% function [logic,name,sad_id,absorption_positions,BD,width] = match(wavelengths, spec, mineral, new_lib)
%[matchedNames,spectral_params_ratio,spectral_params,absorption_positions,absorption_positions2,...
%     soil_logical,valid_indices,matched_positions,matched_lib_spec,min_value] = match_tw3(wavelengths, endspec_nmf_ratio, endspec_nmf, new_lib)

% matchSpectralParams matches spectral parameters to minerals based on defined rules.
%   Inputs:
%       spectral_params - A struct containing spectral band data (e.g., BD1900, BD2250, etc.).
%       absorption_positions - A struct with fields indicating absorption positions (e.g., 'valley1', 'valley2', etc.).
%   Outputs:
%       matchedNames - A cell array containing the names of matched minerals or features.

% Initialize output
addpath(genpath('F:\Mars-global\new_code'));
matchedNames = {};

[absorption_positions_1,~,BD,width,width_S,width_L,kuan] = peak_1(wavelengths,spec,0,0);
% [absorption_positions_2,absorption_positions_2_1,BD_2,width_2,width_S_2,width_L_2,kuan_2] = peak(wavelengths,spec,0,0);
% valid_indices = BD >= 0.001;
valid_indices = BD >= median(BD);
absorption_positions1 = absorption_positions_1(valid_indices);
% absorption_positions1 = absorption_positions1(valid_indices);
BD = BD(valid_indices);
width = width(valid_indices);
width_S = width_S(valid_indices);
width_L = width_L(valid_indices);


% valid_indices2 = absorption_positions > 2.06;
% BD2=BD(valid_indices2);
% value=median(BD2)-0.5*std(BD2);

SAD_1=zeros(31,1);SAD_2=zeros(31,1);
for i=1:31
    lib_ratio = new_lib(i).ratio;lib_ratio=lib_ratio(77:end);
    [~, left3] = min(abs(wavelengths - 2.1));[~, right3] = min(abs(wavelengths - 2.6));
    a=spectral_angle(lib_ratio(left3:end),spec(left3:end));
    b=spectral_angle(lib_ratio(1:left3),spec(1:left3));    
    SAD_1(i) = 0.7*a+0.3*b;
    lib_spectrum = new_lib(i).spec_new;lib_spectrum=lib_spectrum(77:end);
    c=spectral_angle(lib_spectrum(left3:end),spec_average(left3:end));
    d=spectral_angle(lib_spectrum(1:left3),spec_average(1:left3));    
    SAD_2(i) = 0.7*c+0.3*d;
end


logic=false;
logic_spec=false;
pos=find(strcmp({new_lib.name}, mineral));

absorption_positions=absorption_positions1;
% if (SAD_1(pos) < 0.1 || SAD_2(pos) < 0.1) && (ismember(SAD_1(pos), mink(SAD_1, 15)) || ismember(SAD_2(pos), mink(SAD_2, 15)))
if strcmp(mineral, 'al smectite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22)
        logic=true;
    end
end
if strcmp(mineral, 'kaolinite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22)
        logic=true;
    end
end
if strcmp(mineral, 'hydrated silica')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22)
        logic=true;
    end
end

if strcmp(mineral, 'margarite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22) && ...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.36) %&& ...any(absorption_positions >= 2.24 & absorption_positions <= 2.27)
        logic=true;
    end
end
if strcmp(mineral, 'illite muscovite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22) && ...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.36)
        logic=true;
    end
end

if strcmp(mineral, 'fe smectite')
    if any(absorption_positions >= 2.28 & absorption_positions <= 2.33) && ...
            any(absorption_positions >= 2.38 & absorption_positions <= 2.43)
        logic=true;
    end
end
if strcmp(mineral, 'mg smectite')
    if any(absorption_positions >= 2.28 & absorption_positions <= 2.33) && ...
            any(absorption_positions >= 2.38 & absorption_positions <= 2.43)
        logic=true;
    end
end
if strcmp(mineral, 'talc')
    if any(absorption_positions >= 2.28 & absorption_positions <= 2.33) && ...
            any(absorption_positions_1 >= 2.38 & absorption_positions_1 <= 2.42)
        logic=true;
    end
end

if strcmp(mineral, 'epidote')
    if any(absorption_positions >= 2.24 & absorption_positions <= 2.27) && ...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.365) %&& any(absorption_positions >= 1.54 & absorption_positions <= 1.57)
        logic=true;
    end
end
if strcmp(mineral, 'chlorite')
    if any(absorption_positions >= 2.33 & absorption_positions <= 2.365) %&& any(absorption_positions >= 2.24 & absorption_positions <= 2.27)
        logic=true;
    end
end
if strcmp(mineral, 'prehnite')
    if (any(absorption_positions >= 2.22 & absorption_positions <= 2.25) || any(absorption_positions >= 2.27 & absorption_positions <= 2.31)) &&...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.365)
        logic=true;
    end
end

if strcmp(mineral, 'fe ca carbonate')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.55) && ...
            any(absorption_positions >= 2.29 & absorption_positions <= 2.36)
        logic=true;
    end
end
if strcmp(mineral, 'mg carbonate')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.55) && ...
            any(absorption_positions >= 2.29 & absorption_positions <= 2.35)
        logic=true;
    end
end
if strcmp(mineral, 'serpentine')
    if any(absorption_positions_1 >= 2.06 & absorption_positions_1 <= 2.13) && any(absorption_positions >= 2.48 & absorption_positions <= 2.55) && ...
            any(absorption_positions >= 2.29 & absorption_positions <= 2.35)
        logic=true;
    end
end

if strcmp(mineral, 'alunite')
    if any(absorption_positions >= 2.16 & absorption_positions <= 2.19)
        logic=true;
    end
end

if strcmp(mineral, 'jarosite')
    if any(absorption_positions >= 2.25 & absorption_positions <= 2.28)
        logic=true;
    end
end
if strcmp(mineral, 'mono hyd sulf')
    if any(absorption_positions >= 2.39 & absorption_positions <= 2.41) && ...
            any(absorption_positions >= 2.11 & absorption_positions <= 2.15)
        logic=true;
    end
end
if strcmp(mineral, 'hydrox fe sulf')
    if any(absorption_positions >= 2.22 & absorption_positions <= 2.24)
        logic=true;
    end
end

if strcmp(mineral, 'poly hyd sulf')
    if ismember(SAD_1(28), mink(SAD_1, 6))% || ismember(SAD_2(28), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'gypsum')
    if any(absorption_positions >= 2.2 & absorption_positions <= 2.23)&& ...
            any(absorption_positions >= 2.25 & absorption_positions <= 2.29)
        logic=true;
    end
end

if strcmp(mineral, 'bassanite')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.6)% ismember(SAD_1(4), mink(SAD_1, 6)) || ismember(SAD_2(4), mink(SAD_2, 6)
        logic=true;
    end
end
if strcmp(mineral, 'analcime')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.6)
            %ismember(SAD_1(3), mink(SAD_1, 6)) || ismember(SAD_2(3), mink(SAD_2, 6))
        logic=true;
    end
end

if strcmp(mineral, 'chloride')
    if ismember(SAD_1(5), mink(SAD_1, 6)) %|| ismember(SAD_2(5), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'fe olivine')
    if ismember(SAD_1(10), mink(SAD_1, 6)) %|| ismember(SAD_2(10), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'mg olivine')
    if ismember(SAD_1(24), mink(SAD_1, 6)) %|| ismember(SAD_2(24), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'plagioclase')
    if ismember(SAD_1(27), mink(SAD_1, 6)) %|| ismember(SAD_2(27), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'lcp')
    if ismember(SAD_1(21), mink(SAD_1, 6)) %|| ismember(SAD_2(21), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'hcp')
    if ismember(SAD_1(14), mink(SAD_1, 6)) %|| ismember(SAD_2(14), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'hematite')
    if ismember(SAD_1(15), mink(SAD_1, 6)) %|| ismember(SAD_2(15), mink(SAD_2, 6))
        logic=true;
    end
end
if strcmp(mineral, 'co2 ice')
    if min(SAD_1)==SAD_1(pos) %|| min(SAD_2)==SAD_2(pos)
        logic=true;
    end
end
if strcmp(mineral, 'h2o ice')
    if min(SAD_1)==SAD_1(pos) %|| min(SAD_2)==SAD_2(pos)
        logic=true;
    end
end
% end


% if logic==false
[absorption_average_1,~,BD_average,width,width_S,width_L,kuan] = peak_1(wavelengths,spec_average,0,0);
valid_indices_average = BD_average >= median(BD_average);
absorption_average = absorption_average_1(valid_indices_average);
absorption_positions= absorption_average;
if strcmp(mineral, 'al smectite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22)
        logic_spec=true;
    end
end
if strcmp(mineral, 'kaolinite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22)
        logic_spec=true;
    end
end
if strcmp(mineral, 'hydrated silica')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22)
        logic_spec=true;
    end
end

if strcmp(mineral, 'margarite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22) && ...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.36) %&& ...any(absorption_positions >= 2.24 & absorption_positions <= 2.27)
        logic_spec=true;
    end
end
if strcmp(mineral, 'illite muscovite')
    if any(absorption_positions >= 2.19 & absorption_positions <= 2.22) && ...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.36)
        logic_spec=true;
    end
end

if strcmp(mineral, 'fe smectite')
    if any(absorption_positions >= 2.28 & absorption_positions <= 2.33) && ...
            any(absorption_positions >= 2.38 & absorption_positions <= 2.43)
        logic_spec=true;
    end
end
if strcmp(mineral, 'mg smectite')
    if any(absorption_positions >= 2.28 & absorption_positions <= 2.33) && ...
            any(absorption_positions >= 2.38 & absorption_positions <= 2.43)
        logic_spec=true;
    end
end
if strcmp(mineral, 'talc')
    if any(absorption_positions >= 2.28 & absorption_positions <= 2.33) && ...
            any(absorption_average_1 >= 2.38 & absorption_average_1 <= 2.42)
        logic_spec=true;
    end
end

if strcmp(mineral, 'epidote')
    if any(absorption_positions >= 2.24 & absorption_positions <= 2.27) && ...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.365) %&& any(absorption_positions >= 1.54 & absorption_positions <= 1.57)
        logic_spec=true;
    end
end
if strcmp(mineral, 'chlorite')
    if any(absorption_positions >= 2.33 & absorption_positions <= 2.365) %&& any(absorption_positions >= 2.24 & absorption_positions <= 2.27)
        logic_spec=true;
    end
end
if strcmp(mineral, 'prehnite')
    if (any(absorption_positions >= 2.22 & absorption_positions <= 2.25) || any(absorption_positions >= 2.27 & absorption_positions <= 2.31)) &&...
            any(absorption_positions >= 2.33 & absorption_positions <= 2.365)
        logic_spec=true;
    end
end

if strcmp(mineral, 'fe ca carbonate')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.55) && ...
            any(absorption_positions >= 2.29 & absorption_positions <= 2.36)
        logic_spec=true;
    end
end
if strcmp(mineral, 'mg carbonate')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.55) && ...
            any(absorption_positions >= 2.29 & absorption_positions <= 2.35)
        logic_spec=true;
    end
end
if strcmp(mineral, 'serpentine')
    if any(absorption_average_1 >= 2.06 & absorption_average_1 <= 2.13) && any(absorption_positions >= 2.48 & absorption_positions <= 2.55) && ...
            any(absorption_positions >= 2.29 & absorption_positions <= 2.35)
        logic_spec=true;
    end
end

if strcmp(mineral, 'alunite')
    if any(absorption_positions >= 2.16 & absorption_positions <= 2.19)
        logic_spec=true;
    end
end

if strcmp(mineral, 'jarosite')
    if any(absorption_positions >= 2.25 & absorption_positions <= 2.28)
        logic_spec=true;
    end
end
if strcmp(mineral, 'mono hyd sulf')
    if any(absorption_positions >= 2.39 & absorption_positions <= 2.41) && ...
            any(absorption_positions >= 2.11 & absorption_positions <= 2.15)
        logic_spec=true;
    end
end
if strcmp(mineral, 'hydrox fe sulf')
    if any(absorption_positions >= 2.22 & absorption_positions <= 2.24)
        logic_spec=true;
    end
end


if strcmp(mineral, 'poly hyd sulf')
    if ismember(SAD_2(28), mink(SAD_2, 6))%ismember(SAD_1(28), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'gypsum')
    if any(absorption_positions >= 2.2 & absorption_positions <= 2.23)&& ...
            any(absorption_positions >= 2.25 & absorption_positions <= 2.29)
        logic_spec=true;
    end
end

if strcmp(mineral, 'bassanite')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.6)
            %ismember(SAD_2(4), mink(SAD_2, 6))ismember(SAD_1(4), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'analcime')
    if any(absorption_positions >= 2.48 & absorption_positions <= 2.6)
            %ismember(SAD_2(3), mink(SAD_2, 6))ismember(SAD_1(3), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end

if strcmp(mineral, 'chloride')
    if ismember(SAD_2(5), mink(SAD_2, 6))%ismember(SAD_1(5), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'fe olivine')
    if ismember(SAD_2(10), mink(SAD_2, 6))%ismember(SAD_1(10), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'mg olivine')
    if ismember(SAD_2(24), mink(SAD_2, 6))%ismember(SAD_1(24), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'plagioclase')
    if ismember(SAD_2(27), mink(SAD_2, 6))%ismember(SAD_1(27), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'lcp')
    if ismember(SAD_2(21), mink(SAD_2, 6))%ismember(SAD_1(21), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'hcp')
    if ismember(SAD_2(14), mink(SAD_2, 6))%ismember(SAD_1(14), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'hematite')
    if ismember(SAD_2(15), mink(SAD_2, 6))%ismember(SAD_1(15), mink(SAD_1, 6)) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'co2 ice')
    if min(SAD_2)==SAD_2(pos)%min(SAD_1)==SAD_1(pos) || 
        logic_spec=true;
    end
end
if strcmp(mineral, 'h2o ice')
    if min(SAD_2)==SAD_2(pos)%min(SAD_1)==SAD_1(pos) || 
        logic_spec=true;
    end
end
% end


% if any(absorption_positions >= 2.19 & absorption_positions <= 2.22) || any(absorption_positions_2 >= 2.19 & absorption_positions_2 <= 2.22)
%     indices = find(absorption_positions >= 2.17 & absorption_positions <= 2.22);
%     if ~isempty(indices) && all(BD(indices)>=value)
%         [~, idx1] = min(abs(wavelengths-absorption_positions(indices(1))));
%         [~, idx2] = min(abs(wavelengths-width_S(indices(1))));
% %         window_size = 7;  % 窗口大小（必须是奇数）
% %         poly_order = 2;   % 多项式阶数
% %         spec_smooth = sgolayfilt(spec, poly_order, window_size);        
%         end_segment = spec(idx2:idx1);
%         wave_segment = wavelengths(idx2:idx1);
%         dy = diff(end_segment) ./ diff(wave_segment);  % 计算离散导数
%         second_half = dy(ceil(length(dy)/2):end);  % 从中间位置到末尾的部分
%         [max_value, max_idx] = max(second_half);
%         if max_idx > 1 && max_idx < length(second_half)
%             has_value_greater_than_minus_001 = (max_value > second_half(max_idx - 1) + 0.02) && (max_value > second_half(max_idx + 1) + 0.02);
%         else
%             has_value_greater_than_minus_001 = false;  % 若最大值在边界处，无法比较
%         end
% %         has_value_greater_than_minus_001 = any(second_half > -0.1);
%         indices_filtered = indices(absorption_positions(indices) > 2.2);
%         if ~isempty(indices_filtered) && all(width(indices)>0.21)
%             matchedNames{end+1} = 'hydrated silica';
%         elseif has_value_greater_than_minus_001
%             matchedNames{end+1} = 'kaolinite';
%         elseif any(absorption_positions >= 2.34 & absorption_positions <= 2.36)
%             indices = find(absorption_positions >= 2.34 & absorption_positions <= 2.36);
%             if all(BD(indices)>0.002)
%                 if any(absorption_positions >= 2.25 & absorption_positions <= 2.27)
%                     matchedNames{end+1} = 'margarite';
%                 else
%                     matchedNames{end+1} = 'illite muscovite';
%                 end
%             end
%         else
%             matchedNames{end+1} = 'al smectite';
%         end
%     end
% end
% 
% if any(absorption_positions >= 2.28 & absorption_positions <= 2.33)
%     indices = find(absorption_positions >= 2.28 & absorption_positions <= 2.33);
%     if any(BD(indices)>=value)
%         indices_filtered = indices(absorption_positions(indices) < 2.3);
%         if indices_filtered~=0
%             matchedNames{end+1} = 'fe smectite';
%         else
%             matchedNames{end+1} = 'mg smectite';
%             matchedNames{end+1} = 'talc';
%         end
%     end
% end
% 
% indices = find(absorption_positions >= 2.19 & absorption_positions <= 2.22);
% if isempty(indices) || all(BD(indices)<value)
%     if any(absorption_positions >= 2.33 & absorption_positions <= 2.36)
%         indices = find(absorption_positions >= 2.33 & absorption_positions <= 2.36);
%         if all(BD(indices)>0.002)
%             if any(absorption_positions >= 2.24 & absorption_positions <= 2.27)
%                 if any(absorption_positions >= 1.54 & absorption_positions <= 1.57)
%                     matchedNames{end+1} = 'epidote';
%                 else
%                     matchedNames{end+1} = 'chlorite';
%                 end
%             elseif any(absorption_positions >= 1.47 & absorption_positions <= 1.49) && numel(find(absorption_positions >= 2.22 & absorption_positions <= 2.29))==2
%                 matchedNames{end+1} = 'prehnite';
%             end
%         end
%     end
% end
% 
% params=single_calculate_spectral_params(wavelengths, spec);
% fields1 = fieldnames(params);
% values = struct2array(params);
% [sorted_values, sorted_idx] = sort(values, 'descend');
% sorted_spectral_params = struct();
% for ii = 1:length(sorted_idx)
%     sorted_spectral_params.(fields1{sorted_idx(ii)}) = sorted_values(ii);
% end
% params=sorted_spectral_params;
% fields = fieldnames(params);
% values = struct2array(params);
% count = sum(values > 0.005);
% 
% 
% if any(absorption_positions >= 2.48 & absorption_positions <= 2.54)
%     indices = find(absorption_positions >= 2.48 & absorption_positions <= 2.54);
%     if all(BD(indices)>=value)
%         if params.MIN2345_2537 > 0 && isInRange(absorption_positions, 2.3, 2.36)
%             matchedNames{end+1} = 'fe ca carbonate';
%         end
%         if params.MIN2295_2480 > 0 && params.BD2500_2 > 0 && isInRange(absorption_positions, 2.3, 2.36) 
%             matchedNames{end+1} = 'mg carbonate';
%         end
%         if isInRange(absorption_positions, 2.07, 2.13) && isInRange(absorption_positions, 2.3, 2.33) 
%             matchedNames{end+1} = 'serpentine';
%             if any(absorption_positions_2 >= 2.08 & absorption_positions_2 <= 2.13)
%                 indices = find(absorption_positions_2 >= 2.08 & absorption_positions_2 <= 2.13);
%                 if any(BD_2(indices)>=0.003)
%                     matchedNames = {};
%                     matchedNames{end+1} = 'serpentine';
%                 end
%             end
%         end
%     end
% end
% 
% if any(absorption_positions >= 2.16 & absorption_positions <= 2.18) && params.SINDEX2 > 0.001
%     indices = find(absorption_positions >= 2.16 & absorption_positions <= 2.18);
%     if all(BD(indices)>=value)
%         matchedNames{end+1} = 'alunite';
%         if any(absorption_positions_2 >= 2.16 & absorption_positions_2 <= 2.18)
%             indices = find(absorption_positions_2 >= 2.16 & absorption_positions_2 <= 2.18);
%             if any(BD_2(indices)>=0.003)
%                 matchedNames = {};
%                 matchedNames{end+1} = 'alunite';
%             end
%         end
%     end
% end
% 
% if isempty(matchedNames)
%     if any(absorption_positions >= 1.75 & absorption_positions <= 1.8)
%         indices = find(absorption_positions >= 1.75 & absorption_positions <= 1.8);
%         if all(BD(indices)>0.002)
%     %         if any(absorption_positions >= 2.16 & absorption_positions <= 2.18) && params.SINDEX2 > 0.001
%     %             indices = find(absorption_positions >= 2.16 & absorption_positions <= 2.18);
%     %             if all(BD(indices)>0.002)
%     %                 matchedNames{end+1} = 'alunite';
%     %             end
%     %         end
%             if any(absorption_positions >= 2.48 & absorption_positions <= 2.6)
%                 indices = find(absorption_positions >= 2.48 & absorption_positions <= 2.6);
%                 if all(BD(indices)>=value)
%                     if params.SINDEX2 > 0.001 && any(absorption_positions >= 2.25 & absorption_positions <= 2.27)
%                         matchedNames{end+1} = 'bassanite';
%                     else
%                         matchedNames{end+1} = 'analcime';
%                     end
%                 end
%             end
%         end 
%     end
% end
% 
% % if any(absorption_positions >= 1.84 & absorption_positions <= 1.87) && any(absorption_positions >= 2.25 & absorption_positions <= 2.28)
% 
% if any(absorption_positions >= 2.25 & absorption_positions <= 2.28)
% %     indices1 = find(absorption_positions >= 1.84 & absorption_positions <= 1.87);
%     indices2 = find(absorption_positions >= 2.25 & absorption_positions <= 2.28);
%     if all(BD(indices2)>=value) && all(kuan(indices2)==0)%all(BD(indices1)>0.002) && 
%         matchedNames{end+1} = 'jarosite';
%     end
% end
% 
% 
% 
% 
% 
% % spec_1=spec(77:end);
% % wavelengths_1=wavelengths(77:end);
% [result_x,result_y]=Envelope(wavelengths,spec);
% y=interp1(result_x,result_y,wavelengths,'pchip');
% spec_2=spec./y;
% % 1. 使用Savitzky-Golay滤波器进行平滑
% window_size = 7;  % 窗口大小（必须是奇数）
% poly_order = 2;   % 多项式阶数
% % spec_2 = sgolayfilt(spec_2, poly_order, window_size); 
% libEnvelope=zeros(size(spec,1),31);
% lib=zeros(size(spec,1),31);
% for ii=1:31
%     libspec=new_lib(ii).spec_new;
%     libspec=libspec(77:end);
%     [result_xlib,result_ylib]=Envelope(wavelengths,libspec);
%     ylib=interp1(result_xlib,result_ylib,wavelengths,'pchip');
%     libspec=libspec./ylib;
%     libEnvelope(:,ii)=sgolayfilt(libspec, poly_order, window_size);
%     lib(:,ii)=libspec;
% 
% end
% [SAD, table_acos] = sam(libEnvelope, spec_2);
% [SAD, table_acos2] = sam(lib, spec);
% 
% if isempty(matchedNames)
%     if any(absorption_positions >= 2.39 & absorption_positions <= 2.41)
%         if isInRange(absorption_positions, 2.11, 2.15) && table_acos(26)==min(table_acos)
%             matchedNames{end+1} = 'mono hyd sulf';
%         elseif table_acos(28)==min(table_acos)
%             matchedNames{end+1} = 'poly hyd sulf';
%         end
%     end
% end
% 
% if table_acos(17)==min(table_acos)
%     matchedNames{end+1} = 'hydrox fe sulf';
% end
% if table_acos(12)==min(table_acos)
%     matchedNames = {};
%     matchedNames{end+1} = 'gypsum';
% end
% 
% % Rule: Chloride
% [~, start_idx] = min(abs(wavelengths - 2.2));
% % wave = wavelengths(start_idx:end);
% specc = spec(start_idx:end);n = length(specc);
% if n > 30
%     spec_first = specc(1:10);spec_middle = specc(floor(n/2)-5:floor(n/2)+4); spec_last = specc(end-9:end); 
%     % [upper_peaks, upper_locs] = findpeaks(spec, wave);
%     % upper_envelope = interp1(upper_locs, upper_peaks, wave, 'pchip');
%     % dspec = diff(spec) ./ diff(wave);
%     % tolerance = 0.05;
%     if params.IRR2 > 1 && (mean(spec_first) < mean(spec_middle) && mean(spec_middle) < mean(spec_last)) && table_acos(5)==min(table_acos)
%         matchedNames = {};
%         matchedNames{end+1} = 'chloride';
%     end
% end
% 
% % Rule: Olivine
% if isRankBefore('OLINDEX3', fields, 3) && isRankBefore('BD1300', fields, 3)
%     if isInRange(absorption_positions, 1.29, 1.4)
%         matchedNames{end+1} = 'fe olivine';
%     end
%     if isInRange(absorption_positions, 1.2, 1.29)
%         matchedNames{end+1} = 'mg olivine';
%     end
%     if count < 10
%         matchedNames{end+1} = 'plagioclase';
%     end
%     
% end
% 
% % rule
% if params.LCPINDEX2 > 0 && params.LCPINDEX2 >params.HCPINDEX2 && table_acos2(21)==min(table_acos2)
%     matchedNames = {};
%     matchedNames{end+1} = 'lcp';
% end
% if params.HCPINDEX2 > 0 && params.HCPINDEX2 > params.LCPINDEX2 && table_acos2(14)==min(table_acos2)
%     matchedNames = {};
%     matchedNames{end+1} = 'hcp';
% end
% if isRankBefore('BD860_2', fields, 3) && table_acos2(15)==min(table_acos2)
%     matchedNames = {};
%     matchedNames{end+1} = 'hematite';
% end
% 
% % Rule: CO2 ice
% if params.BD1435 > 0.1 && table_acos2(7)==min(table_acos2)
%     matchedNames = {};
%     matchedNames{end+1} = 'co2 ice';
% end
% if isRankBefore('BD1500_2', fields, 3) && table_acos2(13)==min(table_acos2)
%     matchedNames = {};
%     matchedNames{end+1} = 'h2o ice';
% end
% 
% if isempty(matchedNames) || min(table_acos)>0.05 || min(table_acos2)>0.5
%     matchedNames = {};
%     matchedNames{end+1} = 'soil_medium';
% end
% 
% 
% new_lib_names = {new_lib.name};
% matched_positions = zeros(size(matchedNames));
% matched_lib_spec = zeros(size(wavelengths,1),size(matchedNames,2));
% for ii = 1:numel(matchedNames)
%     pos = find(strcmp(new_lib_names, matchedNames{ii}));
%     matched_positions(ii) = pos;
%     spec1= new_lib(pos).spec_new;
%     matched_lib_spec(:,ii)=spec1(77:end);
% end
% [~, left1] = min(abs(wavelengths - 0.4));[~, right1] = min(abs(wavelengths - 1.3));
% [~, left2] = min(abs(wavelengths - 1.3));[~, right2] = min(abs(wavelengths - 2));
% [~, left3] = min(abs(wavelengths - 2.1));[~, right3] = min(abs(wavelengths - 2.6));
% for ii = 1:size(matched_lib_spec,2)
%     a1= matched_lib_spec(left1,ii)-spec(left1);
%     matched_lib_spec1(:,ii) = matched_lib_spec(:,ii)-a1;
%     a2= matched_lib_spec(left2,ii)-spec(left2);
%     matched_lib_spec2(:,ii) = matched_lib_spec(:,ii)-a2;
%     a3= matched_lib_spec(left3,ii)-spec(left3);
%     matched_lib_spec3(:,ii) = matched_lib_spec(:,ii)-a3;
% end
% [SAD, table_acos1] = sam_1(matched_lib_spec1(left1:right1,:), spec(left1:right1,:));
% [SAD, table_acos2] = sam_1(matched_lib_spec2(left2:right2,:), spec(left2:right2,:));
% [SAD, table_acos3] = sam_1(matched_lib_spec3(left3:right3,:), spec(left3:right3,:));
% % 计算加权后的table_acos
% table_acoss = 0.1 * table_acos1 + 0.3 * table_acos2 + 0.6 * table_acos3;
% [min_value, min_index] = min(table_acoss);
% valid_indices = (table_acoss == min_value);
% % name = matchedNames(valid_indices);
% name = matchedNames;
% 
% new_lib_names = {new_lib.name};
% if ~strcmp(name,'soil_medium')
%     name_str = name{1};
%     id = find(strcmp(new_lib_names, name_str));
% %     sad_id=table_acos(id);
%     sad_id=table_acoss;
% else
%     sad_id=0;
% end










% matchedNames = {};
% spectral_params_ratio = single_calculate_spectral_params(wavelengths, endspec_nmf_ratio);
% fields1 = fieldnames(spectral_params_ratio);
% values = struct2array(spectral_params_ratio);
% [sorted_values, sorted_idx] = sort(values, 'descend');
% sorted_spectral_params = struct();
% for ii = 1:length(sorted_idx)
%     sorted_spectral_params.(fields1{sorted_idx(ii)}) = sorted_values(ii);
% end
% spectral_params_ratio=sorted_spectral_params;
% fields = fieldnames(spectral_params_ratio);
% values = struct2array(spectral_params_ratio);
% count = sum(values > 0.005);
% 
% spectral_params = single_calculate_spectral_params(wavelengths, endspec_nmf);
% fields1 = fieldnames(spectral_params);
% values = struct2array(spectral_params);
% [sorted_values, sorted_idx] = sort(values, 'descend');
% sorted_spectral_params = struct();
% for ii = 1:length(sorted_idx)
%     sorted_spectral_params.(fields1{sorted_idx(ii)}) = sorted_values(ii);
% end
% spectral_params=sorted_spectral_params;
% fields_1 = fieldnames(spectral_params);
% values = struct2array(spectral_params);
% count_1 = sum(values > 0.005);
% 
% spec = new_lib(32).spec_new; 
% spec = reshape(spec, [], 1);
% lib_soil=zeros(size(spec,1),31);
% for ii=1:31
%     lib_soil(:,ii)=new_lib(ii).soil_spec_new;
%     a=lib_soil(77,ii)-spec(77);
%     lib_soil(:,ii)=lib_soil(:,ii)-a;
% end
% [SAD, table_acos] = sam(lib_soil, spec);
% sad = SAD(3, (SAD(2, :) == 1));
% if sad<0.05
%     endspec=endspec_nmf_ratio; params=spectral_params_ratio;fields=fields; soil_logical=1;
% else
%     endspec=endspec_nmf; params=spectral_params;fields=fields_1;soil_logical=0;
% end
% 
% % 1. 使用Savitzky-Golay滤波器进行平滑
% window_size = 7;  % 窗口大小（必须是奇数）
% poly_order = 2;   % 多项式阶数
% end_smooth = sgolayfilt(endspec, poly_order, window_size);  % 平滑后的数据
% end_smooth = real(end_smooth);
% 
% % 2. 寻找极小值（吸收谷）
% [~, valleys_idx] = findpeaks(-end_smooth);  % 寻找吸收谷，极小值取负值
% [~, valleys_idx2] = findpeaks(end_smooth);  % 寻找吸收峰
% absorption_positions = wavelengths(valleys_idx);
% absorption_positions2 = wavelengths(valleys_idx2);
% 
% % Rule 1: 
% name={};
% if params.BD2190 > 0.001 && params.BD2210_2 > 0.001
%     name{end+1} = 'al smectite';
% end
% if params.BD2165 > 0.001 && params.MIN2200 > 0.001
%     name{end+1} = 'kaolinite';
% end
% if params.BD2250 > 0.001 && params.BD2190 > 0.001 && params.MIN2250 > 0.001
%     name{end+1} = 'hydrated silica';
% end
% % if params.BD2190 > 0.001 && params.BD2210_2 > 0.001 && params.BD2355 > 0.005
% %     if isInRange(absorption_positions, 2.25, 2.27)
% %         matchedNames{end+1} = 'margarite';
% %     else
% %         matchedNames{end+1} = 'illite muscovite';
% %     end
% % end
% [~, left] = min(abs(wavelengths - 2.1));[~, right] = min(abs(wavelengths - 2.3));
% if length(name) >= 1
%     for i = 1:length(name)
%         idx = find(strcmp({new_lib.name}, name{i}));
%         ratio = new_lib(idx).ratio;
%         ratios(:,i) = ratio(left:right);
%         a=ratio(left)-endspec(left);
%         ratios(:,i)=ratios(:,i)-a;
%     end
%     [SAD, table_acos] = sam_1(ratios, endspec(left:right));[min_value, min_index] = min(table_acos);
%     if min_value<0.05
%         matchedNames{end+1} = name{min_index}; % 逐一存储
%     end
% end
% ratios=[];
% if params.BD2355 > 0.005
%     if params.BD2190 > 0.001 && isInRange(absorption_positions, 2.25, 2.27) && isInRange(absorption_positions, 2.43, 2.46)
%         matchedNames{end+1} = 'margarite';
%     end
%     if params.D2200 > 0.001 && isInRange(absorption_positions, 2.2, 2.22)
%         matchedNames{end+1} = 'illite muscovite';
%     end
%     if params.D2300 > 0.001 
%         matchedNames{end+1} = 'chlorite';
%     end
%     if params.D2300 > 0.001 && isInRange(absorption_positions, 1.54, 1.57)
%         matchedNames{end+1} = 'epidote';
%     end
%     if params.D2300 > 0.001 && isInRange(absorption_positions, 1.46, 1.49) 
%         matchedNames{end+1} = 'prehnite';
%     end
% end
% % Rule 2: 
% name={};
% if params.D2300 > 0.001 && params.BD2290 > 0.001
%     name{end+1} = 'fe smectite';
%     name{end+1} = 'mg smectite';
% end
% [~, left] = min(abs(wavelengths - 2.25));[~, right] = min(abs(wavelengths - 2.55));
% if length(name) >= 1
%     for i = 1:length(name)
%         idx = find(strcmp({new_lib.name}, name{i}));
%         ratio = new_lib(idx).ratio;
%         ratios(:,i) = ratio(left:right);
%         a=ratio(left)-endspec(left);
%         ratios(:,i)=ratios(:,i)-a;
%     end
%     [SAD, table_acos] = sam_1(ratios, endspec(left:right));name=name(SAD(2, :) == 1);
%     if min(table_acos)<0.05
%         matchedNames{end+1} = name{1}; % 逐一存储
%     end
% end
% ratios=[];
% 
% name={};
% if params.D2300 > 0 && params.ISLOPE1 > 0 %&& isInRange(absorption_positions, 2.3, 2.33) && isInRange(absorption_positions, 2.37, 2.39) 
%     name{end+1} = 'talc';
% end
% if params.D2300 > 0 && isInRange(absorption_positions, 2.31, 2.33) && isInRange(absorption_positions, 2.48, 2.53) 
%     name{end+1} = 'serpentine';
% end
% % Rule 3:
% if params.MIN2345_2537 > 0 && isInRange(absorption_positions, 2.3, 2.36) && isInRange(absorption_positions, 2.48, 2.54) % && spectral_params.MIN2345_2537 > spectral_params.MIN2295_2480  && spectral_params.IRR2 < 1 
%     name{end+1} = 'fe ca carbonate';
% end
% [~, left] = min(abs(wavelengths - 2.25));[~, right] = min(abs(wavelengths - 2.55));
% if length(name) >= 1
%     for i = 1:length(name)
%         idx = find(strcmp({new_lib.name}, name{i}));
%         ratio = new_lib(idx).ratio;
%         ratios(:,i) = ratio(left:right);
%         a=ratio(left)-endspec(left);
%         ratios(:,i)=ratios(:,i)-a;
%     end
%     [SAD, table_acos] = sam_1(ratios, endspec(left:right));name=name(SAD(2, :) == 1);
%     if min(table_acos)<0.05
%         matchedNames{end+1} = name{1};% 逐一存储
%     end
% end
% if params.MIN2295_2480 > 0 && params.BD2500_2 > 0 && isInRange(absorption_positions, 2.3, 2.36) && isInRange(absorption_positions, 2.48, 2.54) % && spectral_params.MIN2295_2480 > spectral_params.MIN2345_2537 && spectral_params.IRR2 < 1 
%     matchedNames{end+1} = 'mg carbonate';
% end
% ratios=[];

% % Rule 4: 
% name={};
% if params.SINDEX2 > 0.001
%     if params.BD2190 > 0.001 && params.BD1750_2 > 0.001
%         matchedNames{end+1} = 'alunite';
%     end
%     if isRankBefore('BD2100_2', fields, 5) 
%         matchedNames{end+1} = 'mono hyd sulf';
%     end
%     if params.BD1900r2 > 0 && isInRange(absorption_positions, 1.42, 1.45) && isInRange(absorption_positions, 1.93, 1.95)
%         name{end+1} = 'poly hyd sulf';
%     end
% end
% 
% if params.BD2500_2 > 0 && isInRange(absorption_positions, 1.78, 1.80) && params.BD1900r2 > 0.001
%     name{end+1} = 'analcime';
% end
% if params.BD2500_2 > 0.001 && isInRange(absorption_positions, 1.75, 1.78)
%     name{end+1} = 'bassanite';
% end
% [~, left1] = min(abs(wavelengths - 1.4));[~, right1] = min(abs(wavelengths - 1.85));
% [~, left2] = min(abs(wavelengths - 2.1));[~, right2] = min(abs(wavelengths - 2.6));
% if length(name) >= 1
%     for i = 1:length(name)
%         idx = find(strcmp({new_lib.name}, name{i}));
%         ratio = new_lib(idx).ratio;
%         ratios1(:,i) = ratio(left1:right1);
%         a=ratio(left1)-endspec(left1);
%         ratios1(:,i)=ratios1(:,i)-a;
%         ratios2(:,i) = ratio(left2:right2);
%         a=ratio(left2)-endspec(left2);
%         ratios2(:,i)=ratios2(:,i)-a;
%     end
%     [SAD, table_acos1] = sam_1(ratios1, endspec(left1:right1));
%     [SAD, table_acos2] = sam_1(ratios2, endspec(left2:right2));
%     table_acos = 0.5 * table_acos1 + 0.5 * table_acos2;
%     [min_value, min_index] = min(table_acos);
%     if min_value<0.05
%         matchedNames{end+1} = name{min_index};% 逐一存储
%     end
% end
% 
% 
% lib=zeros(size(spec,1),31);
% for ii=1:31
%     lib(:,ii)=new_lib(ii).spec_new;
% end
% [SAD, table_acos] = sam(lib, endspec_nmf);
% if (spectral_params.BD2265 > 0.001 || spectral_params_ratio.BD2265 > 0.001) && isInRange(absorption_positions, 1.84, 1.86) && table_acos(19)<0.5
%     matchedNames{end+1} = 'jarosite';
% end
% if params.BD2230 > 0.001 && table_acos(17)<0.5
%     matchedNames{end+1} = 'hydrox fe sulf';
% end
% if params.BD1750_2 > 0.001 && table_acos(12)==min(table_acos)
%     matchedNames = {};
%     matchedNames{end+1} = 'gypsum';
% end














function result = isInRange(value, lower, upper)
% Checks if a value is within a specified range (inclusive).
result =  any(value >= lower & value <= upper);
end

function result = isRankBefore(field_names, field, rank)
field_index = find(strcmp(field, field_names));
result = field_index <= rank;
end
end