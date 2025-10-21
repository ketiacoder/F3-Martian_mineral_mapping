function [absorption_positions,ab_Prominence,final_absorption_positions,BD,width,width_S,width_L,kuan] = peak(wavelengths,reflectance,smooth,fig,p)
addpath(genpath('F:\01-code\HyperMars-1'));
if smooth == 1
    reflectance=reflectance(77:end);
    wavelengths=wavelengths(77:end);
    [result_x,result_y]=Envelope(wavelengths,reflectance);
    y=interp1(result_x,result_y,wavelengths,'pchip');
    reflectance=reflectance./y;
    % 1. 使用Savitzky-Golay滤波器进行平滑
    window_size = 7;  % 窗口大小（必须是奇数）
    poly_order = 2;   % 多项式阶数
    reflectance = sgolayfilt(reflectance, poly_order, window_size); 
%     figure;plot(wavelengths, reflectance, 'b', 'LineWidth', 1.5);
end
if fig==1
    figure;plot(wavelengths, reflectance, 'b', 'LineWidth', 1.5);
end

% 深度
y_range = quantile(reflectance, 0.975) - quantile(reflectance, 0.025);  % 95%范围
prominenceThresh1 = y_range / 10;
if p==0
    prominenceThresh2 = y_range / 50;
elseif p==1
    prominenceThresh2 = y_range / 20;
else
    prominenceThresh2 = 0;
end
[peaks, locs] = findpeaks(-reflectance,'MinPeakProminence', prominenceThresh1); % 对反射率取负值来找到最小值，吸收峰对应反射率最低点
ab_Prominence = wavelengths(locs);



% 1. 使用 findpeaks 找到吸收峰位置
[peaks, locs] = findpeaks(-reflectance); % 对反射率取负值来找到最小值，吸收峰对应反射率最低点
absorption_positions = wavelengths(locs);
[peaks1, locs1] = findpeaks(reflectance); % 对反射率取负值来找到最小值，吸收峰对应反射率最低点
absorption_positions1 = wavelengths(locs1);
% 求解吸收宽度和吸收深度，设定阈值，表示两个吸收峰之间的最小距离（例如 0.015）
distance_threshold = 0.015;
kuan=zeros(length(locs));
BD=[];width=[];width_S=[];width_L=[];
final_absorption_positions = [];

for i = 1:length(locs)
    Current_idx = locs(i);
    Current_peak = reflectance(Current_idx);
    % ---------------- 查找左侧边界:找到最高反射率且 > 当前吸收的最远点 ----------------
    IntervalLeft = 1;  % 默认左边界是数据开头
    maxRef = -inf;
    maxRefIdx = 1;
    for idx = Current_idx-1:-1:1
        if reflectance(idx) > Current_peak
            if reflectance(idx) > maxRef
                maxRef = reflectance(idx);
                maxRefIdx = idx;
            end
        else
            break;
        end
    end
    IntervalLeft = maxRefIdx;

    % ---------- 右侧边界：找到最高反射率且 > 当前吸收的最远点 ----------
    IntervalRight = length(reflectance);
    maxRef = -inf;
    maxRefIdx = length(reflectance);
    for idx = Current_idx+1:1:length(reflectance)
        if reflectance(idx) > Current_peak
            if reflectance(idx) > maxRef
                maxRef = reflectance(idx);
                maxRefIdx = idx;
            end
        else
            break;
        end
    end
    IntervalRight = maxRefIdx;

    depth_ZUO = reflectance(IntervalLeft) - Current_peak;
    depth_YOU = reflectance(IntervalRight) - Current_peak;

    if min(depth_ZUO, depth_YOU) > prominenceThresh2 && max(depth_ZUO, depth_YOU) > prominenceThresh1
        final_absorption_positions = [final_absorption_positions, absorption_positions(i)];
    end
end
% for i = 1:length(locs)
%     loc = locs(i);
%     wave_C=wavelengths(loc);
%     % 寻找左侧最近的吸收谷
%     left_range = locs1(locs1 < loc);  % 左侧的吸收峰位置
%     left = locs(locs < loc);
%     if ~isempty(left_range)
%         wave_S = wavelengths(left_range(end));  % 对应的波长位置
%         if ~isempty(left)
%             wave1=wavelengths(loc);
%             wave2=wavelengths(left(end));
%             % 如果左侧谷与吸收峰的距离小于阈值，继续向外寻找
%             while abs(wave1 - wave2) < distance_threshold
%                 kuan(i)=1;
%                 left_range = left_range(1:end-1);  % 继续寻找更远的左侧吸收峰  
%                 if ~isempty(left_range)
%                     wave_S = wavelengths(left_range(end));% 更新左侧谷
%                     wave1=wavelengths(left(end));
%                     left = left(1:end-1);
%                     if ~isempty(left)
%                         wave2= wavelengths(left(end));
%                     else
%                         break;
%                     end
%                 else
%                     wave_S = wavelengths(1);
%                     break;  % 如果没有左侧谷了，跳出循环
%                 end
%             
%             end            
%         end
%     else
%         wave_S = wavelengths(1);  % 如果没有左侧吸收峰，取第一个波长值
%     end
% 
%     % 寻找右侧最近的吸收谷
%     right_range = locs1(locs1 > loc);  % 右侧的吸收峰位置
%     right = locs(locs > loc);
%     if ~isempty(right_range)
%         wave_L = wavelengths(right_range(1));
%         if ~isempty(right)
%             wave1=wavelengths(loc);
%             wave2=wavelengths(right(1));
%             while abs(wave1 - wave2) < distance_threshold
%                 kuan(i)=1;
%                 right_range = right_range(2:end);  % 继续寻找更远的左侧吸收峰  
%                 if ~isempty(right_range)
%                     wave_L = wavelengths(right_range(1));% 更新左侧谷
%                     wave1=wavelengths(right(1));
%                     right = right(2:end);
%                     if ~isempty(right)
%                         wave2= wavelengths(right(1));
%                     else
%                         break;
%                     end
%                 else
%                     wave_L = wavelengths(end);
%                     break;  % 如果没有左侧谷了，跳出循环
%                 end
%             end
%         end
%     else
%         wave_L = wavelengths(end);  % 如果没有右侧吸收峰，取最后一个波长值
%     end
% 
%     lambdaC=wave_C;
%     lambdaS=wave_S;
%     lambdaL=wave_L;
%     [BD(i),BDratio(i),depth_ZUO(i),depth_YOU(i)] = computeBDRatio(wavelengths, reflectance, lambdaS, lambdaL, lambdaC);
%     width(i)=wave_L-wave_S;width_L(i)=wave_L;width_S(i)=wave_S;
% 
%     
%     if min(depth_ZUO(i), depth_YOU(i)) > prominenceThresh2 && max(depth_ZUO(i), depth_YOU(i)) > prominenceThresh1
%         final_absorption_positions = [final_absorption_positions, absorption_positions(i)];
%     end
% end

end

function [BD,BDratio,depth_ZUO,depth_YOU] = computeBDRatio(wavelengths, reflectance, lambdaS, lambdaL, lambdaC)
    % 计算 R_C / R_C*
    % 输入：
    % wavelengths: 波长列向量
    % reflectance: 反射率列向量
    % lambdaS: 短波长点
    % lambdaL: 长波长点
    % lambdaC: 中心波长点
    % 输出：
    % ratio: R_C / R_C* 的结果

    % 找到对应波长点的索引
    idxS = findClosestIndex(wavelengths, lambdaS);
    idxL = findClosestIndex(wavelengths, lambdaL);
    idxC = findClosestIndex(wavelengths, lambdaC);

    % 提取对应的反射率值
    RS = reflectance(idxS);
    RL = reflectance(idxL);
    RC = reflectance(idxC);

    % 计算线性插值权重
    b = (wavelengths(idxC) - wavelengths(idxS)) / (wavelengths(idxL) - wavelengths(idxS));
    a = 1 - b;

    % 计算连续统反射率 R_C*
    RC_star = a * RS + b * RL;

    % 计算 R_C / R_C*
    BDratio = RC / RC_star;
    BD=1-BDratio;
    depth=RC_star-RC;
    depth_ZUO=RS-RC;
    depth_YOU=RL-RC;
end
function idx = findClosestIndex(array, value)
    % 找到数组中最接近目标值的索引
    [~, idx] = min(abs(array - value));
end