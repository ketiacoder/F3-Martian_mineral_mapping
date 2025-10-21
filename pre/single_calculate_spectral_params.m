function spectral_params = single_calculate_spectral_params(wavelengths, reflectance)
    % Calculate spectral parameters based on the given wavelength and reflectance values.    
    % Input:
    % wavelengths: 波长列向量
    % reflectance: 对应的反射率列向量
    % Output:
    % spectral_params: 包含所有计算参数的结构体

    % 检查输入大小
    if length(wavelengths) ~= length(reflectance)
        error('波长和反射率向量必须具有相同长度');
    end
    if wavelengths(1) < 1
        wavelengths = wavelengths * 1000;
    end

    % 初始化结果结构体
    spectral_params = struct();

%     % Interpolation for exact values
%     interpReflectance = @(x) interp1(wavelength, reflectance, x, 'linear');

    % 定义辅助函数：找到最接近目标波长的索引
    findIndex = @(w) findClosestIndex(wavelengths, w);
% 
%     % 1. R770: 0.77-μm reflectance
%     spectral_params.R770 = reflectance(findIndex(770));
% 
%     % 2. RBR: Red/Blue ratio
%     spectral_params.RBR = reflectance(findIndex(770)) / reflectance(findIndex(440));

%     % 3. BD530_2: 0.53-μm band depth
%     BD530_2_ratio = computeBDRatio(wavelengths, reflectance, 440, 614, 530);
%     spectral_params.BD530_2 = 1 - BD530_2_ratio;

%     % 4. SH600_2: 0.6-μm shoulder height
%     SH600_2_ratio = computeBDRatio(wavelengths, reflectance, 533, 716, 600);
%     spectral_params.SH600_2 = 1 - 1 / SH600_2_ratio;
% 
%     % 5. SH770: 0.77-μm shoulder height
%     SH770_ratio = computeBDRatio(wavelengths, reflectance, 716, 860, 775);
%     spectral_params.SH770 = 1 - 1 / SH770_ratio;
% 
%     % 6. BD640_2: 0.64-μm band depth
%     BD640_2_ratio = computeBDRatio(wavelengths, reflectance, 600, 760, 624);
%     spectral_params.BD640_2 = 1 - BD640_2_ratio;

    % 7. BD860_2: 0.86-μm band depth
    BD860_2_ratio = computeBDRatio(wavelengths, reflectance, 755, 977, 860);
    spectral_params.BD860_2 = 1 - BD860_2_ratio;

%     % 8. BD920_2: 0.92-μm band depth
%     BD920_2_ratio = computeBDRatio(wavelengths, reflectance, 807, 984, 920);
%     spectral_params.BD920_2 = 1 - BD920_2_ratio;
% 
%     % 9. RPEAK1: Reflectance peak 1
%     % RPEAK1 是 VNIR 波长范围内光谱的反射率峰值波长，即使用五阶多项式拟合光谱反射率数据，然后找到其一阶导数为 0 的波长点。
%     valid_idx = (wavelengths >= 0) & (wavelengths <= 1023);
%     filtered_wavelengths = wavelengths(valid_idx);
%     filtered_reflectance = reflectance(valid_idx);
%     p_VNIR = polyfit(filtered_wavelengths, filtered_reflectance, 5); % 五阶多项式拟合反射率
%     dp = polyder(p_VNIR); % 导数多项式系数，计算拟合曲线的一阶导数
%     critical_points = roots(dp);
%     valid_points = critical_points(imag(critical_points) == 0 & ...
%                                     critical_points >= min(filtered_wavelengths) & ...
%                                     critical_points <= max(filtered_wavelengths));
%     if isempty(valid_points)
% %         warning('未找到有效的极值点，RPEAK1 设置为 NaN');
%         spectral_params.RPEAK1 = 1000;
%         return;
%     end
%     reflectance_at_points = polyval(p_VNIR, valid_points); % 计算反射率值，找出反射率最大的极值点
%     [~, max_idx] = max(reflectance_at_points);
%     spectral_params.RPEAK1 = valid_points(max_idx); % 最大反射率对应的波长
% 
%     % 10. BDI1000VIS: 1-μm integrated band depth (VNIR)
%     R833 = reflectance(findIndex(833));W833 = wavelengths(findIndex(833));
%     R1030 = reflectance(findIndex(1030));W1030 = wavelengths(findIndex(1030));
%     valid_idx_1 = (wavelengths >= W833) & (wavelengths <= W1030);
%     wavelengths_valid = wavelengths(valid_idx_1);
%     reflectance_valid = reflectance(valid_idx_1);
%     R_continuum = polyval(p_VNIR, wavelengths_valid); % 计算连续统上的反射率
%     normalized_band_depth = 1 - (reflectance_valid ./ R_continuum); % 计算归一化的带深度
%     spectral_params.BDI1000VIS = trapz(wavelengths_valid, normalized_band_depth); % 使用梯形积分法对归一化的带深度进行积分
% 
%     % 11. BDI1000IR: 1-μm integrated band depth (IR)
%     W1045 = wavelengths(findIndex(1045)); W1255 = wavelengths(findIndex(1255));
%     W1300 = wavelengths(findIndex(1300)); W1870 = wavelengths(findIndex(1870));
%     W2430 = wavelengths(findIndex(2430)); W2600 = wavelengths(findIndex(2600));
%     range_band = [W1045, W1255];   % 积分带范围
%     range_fit1 = [W1300, W1870];   % 第一个拟合区间
%     range_fit2 = [W2430, W2600];   % 第二个拟合区间
%     valid_fit1_idx = (wavelengths >= range_fit1(1)) & (wavelengths <= range_fit1(2));
%     valid_fit2_idx = (wavelengths >= range_fit2(1)) & (wavelengths <= range_fit2(2));
%     median_R1 = median(reflectance(valid_fit1_idx)); % 1.3-1.87 μm 获取中值反射率
%     median_R2 = median(reflectance(valid_fit2_idx)); % 2.43-2.6 μm
%     fit_lambda = [mean(range_fit1), mean(range_fit2)];
%     fit_reflectance = [median_R1, median_R2];
%     fit_coeff = polyfit(fit_lambda, fit_reflectance, 1); % 一阶线性拟合，构建线性拟合的连续统
%     valid_band_idx = (wavelengths >= range_band(1)) & (wavelengths <= range_band(2)); % 筛选积分范围内的波长和反射率
%     wavelengths_band = wavelengths(valid_band_idx);
%     reflectance_band = reflectance(valid_band_idx);  
%     continuum_band = polyval(fit_coeff, wavelengths_band); % 计算积分范围内的连续统反射率
%     normalized_band_depth = 1 - (reflectance_band ./ continuum_band); % 计算归一化带深度
%     spectral_params.BDI1000IR = trapz(wavelengths_band, normalized_band_depth); % 使用梯形积分法对归一化带深度进行积分
% 
%     % 12. R1300: IR albedo
%     spectral_params.R1300 = reflectance(findIndex(1300));

    % 13. BD1300: 1.3-μm absorption band depth associated with Fe2+ substitution in plagioclase
    BD1300_ratio = computeBDRatio(wavelengths, reflectance, 1080, 1750, 1320);
    spectral_params.BD1300 = 1 - BD1300_ratio;
    
    % 14. OLINDEX3: 1-μm feature center index
    lambdaS = 1750; lambdaL = 1862;
    RB1210 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1210);
    RB1250 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1250);
    RB1263 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1263);
    RB1276 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1276);
    RB1330 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1330);
    spectral_params.OLINDEX3 = RB1210 * 0.1 + RB1250 * 0.1 + RB1263 * 0.2 +RB1276 * 0.2 + RB1330 * 0.4; % 加权计算 OLINDEX3
    
    % 15. LCPINDEX2: Detect broad absorption centered at 1.81 µm
    lambdaS = 1560; lambdaL = 2450;
    RB1690 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1690);
    RB1750 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1750);
    RB1810 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1810);
    RB1870 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 1870);
    spectral_params.LCPINDEX2 = RB1690 * 0.2 + RB1750 * 0.2 + RB1810 * 0.3 +RB1870 * 0.3; % 加权计算 

    % 16. HCPINDEX2: Detect broad absorption centered at 2.12 µm 
    lambdaS = 1690; lambdaL = 2530;
    RB2120 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 2120);
    RB2140 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 2140);
    RB2230 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 2230);
    RB2250 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 2250);
    RB2430 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 2430);
    RB2460 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 2460);
    spectral_params.HCPINDEX2 = RB2120 * 0.1 + RB2140 * 0.1 + RB2230 * 0.15 +RB2250 * 0.3 + RB2430 * 0.2 + RB2460 * 0.15; % 加权计算

%     % 17. VAR: 1.0-2.3-µm spectral variance光谱方差  
%     valid_idx = (wavelengths >= 1000) & (wavelengths <= 2300); % 筛选波长和反射率在范围内的部分
%     wavelengths_valid = wavelengths(valid_idx);
%     reflectance_valid = reflectance(valid_idx);    
%     fit_coeff = polyfit(wavelengths_valid, reflectance_valid, 1); % 一阶拟合 对波长和反射率进行线性拟合
%     reflectance_fit = polyval(fit_coeff, wavelengths_valid); % 拟合反射率值
%     residuals = reflectance_valid - reflectance_fit; % 残差
%     spectral_params.VAR = sum(residuals.^2); % 偏差平方和

    % 18. ISLOPE1: Spectral slope
    R1815 = reflectance(findIndex(1815));W1815 = wavelengths(findIndex(1815));
    R2530 = reflectance(findIndex(2530));W2530 = wavelengths(findIndex(2530));
    spectral_params.ISLOPE1 = (R1815 - R2530) / (W2530 - W1815);

    % 19. BD1400: 1.4-μm band depth H2O & -OH 
    BD1400_ratio = computeBDRatio(wavelengths, reflectance, 1330, 1467, 1395);
    spectral_params.BD1400 = 1 - BD1400_ratio;

    % 20. BD1435: 1.435-μm band depth CO2 ice
    BD1435_ratio = computeBDRatio(wavelengths, reflectance, 1370, 1470, 1435);
    spectral_params.BD1435 = 1 - BD1435_ratio;

    % 21. BD1500_2: 1.5-μm band depth H2O ice 
    BD1500_2_ratio = computeBDRatio(wavelengths, reflectance, 1367, 1808, 1525);
    spectral_params.BD1500_2 = 1 - BD1500_2_ratio;

%     % 22. ICER1_2: CO2 and H2O ice band depth ratio 
%     spectral_params.ICER1_2 = 1 - (BD1435_ratio / BD1500_2_ratio);

    % 23. BD1750_2: 1.7-µm H2O band depth
    BD1750_2_ratio = computeBDRatio(wavelengths, reflectance, 1690, 1815, 1750);
    spectral_params.BD1750_2 = 1 - BD1750_2_ratio;

    % 24. BD1900_2: 1.9-μm H2O band depth
    BD1930_ratio = computeBDRatio(wavelengths, reflectance, 1850, 2067, 1930);
    BD1985_ratio = computeBDRatio(wavelengths, reflectance, 1850, 2067, 1985);
    spectral_params.BD1900_2 = 0.5*(1 - BD1930_ratio)+0.5*(1 - BD1985_ratio);

    % 25. BD1900r2: 1.9-μm H2O band depth
    lambdaS = 1850; lambdaL = 2060;
    a1 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1908); a2 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1914);
    a3 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1921); a4 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1928);
    a5 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1934); a6 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1941);
    b1 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1862); b2 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1869);
    b3 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 1875); b4 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2112);
    b5 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2120); b6 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2126);
    spectral_params.BD1900r2 = 1 - (a1+a2+a3+a4+a5+a6)/(b1+b2+b3+b4+b5+b6);

%     % 26. BDI2000: 2-µm integrated band depth
%     W1660 = wavelengths(findIndex(1660)); W2390 = wavelengths(findIndex(2390));
%     W1300 = wavelengths(findIndex(1300)); W1870 = wavelengths(findIndex(1870));
%     W2530 = wavelengths(findIndex(2530)); 
%     range_band = [W1660, W2390];   % 积分带范围
%     range_fit1 = [W1300, W1870];   % 第一个拟合区间
%     valid_fit1_idx = (wavelengths >= range_fit1(1)) & (wavelengths <= range_fit1(2));    
%     median_R1 = median(reflectance(valid_fit1_idx)); % 1.3-1.87 μm 获取中值反射率
%     median_R2 = reflectance(findIndex(2530)); % 2.43-2.6 μm
%     fit_lambda = [mean(range_fit1), W2530];
%     fit_reflectance = [median_R1, median_R2];
%     fit_coeff = polyfit(fit_lambda, fit_reflectance, 1); % 一阶线性拟合，构建线性拟合的连续统
%     valid_band_idx = (wavelengths >= range_band(1)) & (wavelengths <= range_band(2)); % 筛选积分范围内的波长和反射率
%     wavelengths_band = wavelengths(valid_band_idx);
%     reflectance_band = reflectance(valid_band_idx);  
%     continuum_band = polyval(fit_coeff, wavelengths_band); % 计算积分范围内的连续统反射率
%     normalized_band_depth = 1 - (reflectance_band ./ continuum_band); % 计算归一化带深度
%     spectral_params.BDI2000 = trapz(wavelengths_band, normalized_band_depth); % 使用梯形积分法对归一化带深度进行积分

    % 27. BD2100_2: 2.1-µm shifted H2O band depth
    BD2100_2_ratio = computeBDRatio(wavelengths, reflectance, 1930, 2250, 2132);
    spectral_params.BD2100_2 = 1 - BD2100_2_ratio;

    % 28. BD2165: 2.165-µm AlOH band depth
    BD2165_ratio = computeBDRatio(wavelengths, reflectance, 2120, 2230, 2165);
    spectral_params.BD2165 = 1 - BD2165_ratio;

    % 29. BD2190: 2.190-µm AlOH band depth 
    BD2190_ratio = computeBDRatio(wavelengths, reflectance, 2120, 2250, 2185);
    spectral_params.BD2190 = 1 - BD2190_ratio;

    % 30. MIN2200: 2.16-µm Si-OH band depth and 2.21-µm H bound Si-OH band depth (doublet) 
    BD2200_1_ratio = computeBDRatio(wavelengths, reflectance, 2120, 2350, 2165);
    BD2200_2_ratio = computeBDRatio(wavelengths, reflectance, 2120, 2350, 2210);
    spectral_params.MIN2200 = min([1 - BD2200_1_ratio, 1 - BD2200_2_ratio]);

    % 31. BD2210_2: 2.21-µm Al-OH band depth
    BD2210_2_ratio = computeBDRatio(wavelengths, reflectance, 2165, 2250, 2210);
    spectral_params.BD2210_2 = 1 - BD2210_2_ratio;

    % 32. D2200: 2.2-µm dropoff
    lambdaS = 1815; lambdaL = 2430;
    a1 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2210); a2 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2230);
    a3 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2165);
    spectral_params.D2200 = 1 - (a1+a2) / (2*a3);

    % 33. BD2230: 2.23-µm band depth
    BD2230_ratio = computeBDRatio(wavelengths, reflectance, 2210, 2252, 2235);
    spectral_params.BD2230 = 1 - BD2230_ratio;

    % 34. BD2250: 2.25-µm band depth broad Al-OH and Si-OH band depth
    BD2250_ratio = computeBDRatio(wavelengths, reflectance, 2120, 2340, 2245);
    spectral_params.BD2250 = 1 - BD2250_ratio;

    % 35. MIN2250: 2.21-µm Si-OH band depth and 2.26-µm H-bound Si-OH band depth
    BD2250_1_ratio = computeBDRatio(wavelengths, reflectance, 2165, 2350, 2210);
    BD2250_2_ratio = computeBDRatio(wavelengths, reflectance, 2165, 2350, 2265);
    spectral_params.MIN2250 = min([1 - BD2250_1_ratio, 1 - BD2250_2_ratio]);

    % 36. BD2265: 2.265-µm band depth
    BD2265_ratio = computeBDRatio(wavelengths, reflectance, 2210, 2340, 2265);
    spectral_params.BD2265 = 1 - BD2265_ratio;

    % 37. BD2290: 2.3-µm Mg,Fe-OH band depth or 2.292-µm CO2 ice band depth
    BD2290_ratio = computeBDRatio(wavelengths, reflectance, 2250, 2350, 2290);
    spectral_params.BD2290 = 1 - BD2290_ratio;

    % 38. D2300: 2.3-µm dropoff
    lambdaS = 1815; lambdaL = 2530;
    a1 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2290); a2 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2320);
    a3 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2330); b1 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2120);
    b2 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2170); b3 = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, 2210);
    spectral_params.D2300 = 1 - (a1+a2+a3) / (b1+b2+b3);

    % 39. BD2355: 2.35-µm band depth
    BD2355_ratio = computeBDRatio(wavelengths, reflectance, 2300, 2450, 2355);
    spectral_params.BD2355 = 1 - BD2355_ratio;

    % 40. SINDEX2: Inverse lever rule to detect convexity at 2.29 μm due to 2.1-μm & 2.4-μm absorptions
    SINDEX2_ratio = computeBDRatio(wavelengths, reflectance, 2120, 2400, 2290);
    spectral_params.SINDEX2 = 1 - 1 / SINDEX2_ratio;

%     % 41. ICER2_2: 2.7-μm CO2 ice band
%     lambdaS = 2456; lambdaL = 2530;
%     RB2600 = computeRB(wavelengths, reflectance, lambdaS, lambdaL, 2600);
%     spectral_params.ICER2_2 = RB2600;

    % 42. MIN2295_2480: Mg Carbonate overtone band depth
    BD2295_ratio = computeBDRatio(wavelengths, reflectance, 2165, 2364, 2295);
    BD2480_ratio = computeBDRatio(wavelengths, reflectance, 2364, 2570, 2480);
    spectral_params.MIN2295_2480 = min([1 - BD2295_ratio, 1 - BD2480_ratio]);

    % 43. MIN2345_2537: Ca/Fe Carbonate overtone band depth
    BD2345_ratio = computeBDRatio(wavelengths, reflectance, 2250, 2430, 2345);
    BD2537_ratio = computeBDRatio(wavelengths, reflectance, 2430, 2602, 2537);
    spectral_params.MIN2345_2537 = min([1 - BD2345_ratio, 1 - BD2537_ratio]);

    % 44. BD2500_2: Mg Carbonate overtone band depth
    BD2500_ratio = computeBDRatio(wavelengths, reflectance, 2364, 2570, 2480);
    spectral_params.BD2500_2 = 1 - BD2500_ratio;

%     % 45. BD3000: 3-µm H2O band depth
%     R3000 = reflectance(findIndex(3000));R2530 = reflectance(findIndex(2530));R2210 = reflectance(findIndex(2210));
%     spectral_params.BD3000 = 1 - (R3000 / (R2530*(R2530/R2210)));
% 
%     % 46. BD3100: 3.1-µm H2O ice band depth
%     BD3100_ratio = computeBDRatio(wavelengths, reflectance, 3000, 3250, 3120);
%     spectral_params.BD3100 = 1 - BD3100_ratio;
% 
%     % 47. BD3200: 3.2-µm CO2 ice band depth
%     BD3200_ratio = computeBDRatio(wavelengths, reflectance, 3250, 3390, 3320);
%     spectral_params.BD3200 = 1 - BD3200_ratio;
% 
%     % 48. BD3400_2: 3.4-µm carbonate band depth
%     BD3400_2_ratio = computeBDRatio(wavelengths, reflectance, 3250, 3630, 3420);
%     spectral_params.BD3400_2 = 1 - BD3400_2_ratio;
% 
%     % 49. CINDEX2: Inverse lever rule to detect convexity at 3.6 μm due to 3.4-μm & 3.9 μm
%     CINDEX2_ratio = computeBDRatio(wavelengths, reflectance, 3450, 3875, 3610);
%     spectral_params.CINDEX2 = 1 - 1 / CINDEX2_ratio;
% 
%     % Atmospheric Parameters and False Color Browse Product Components 
%     % 50. R440: 0.44-µm reflectance
%     spectral_params.R440 = reflectance(findIndex(440));
% 
%     % 51. R530: 0.53-µm reflectance
%     spectral_params.R530 = reflectance(findIndex(530));
% 
%     % 52. R600: 0.60-µm reflectance
%     spectral_params.R600 = reflectance(findIndex(600));
% 
%     % 53. IRR1: IR ratio 1
%     spectral_params.IRR1 = reflectance(findIndex(800)) / reflectance(findIndex(997));
% 
%     % 54. R1080: 1.08-µm reflectance
%     spectral_params.R1080 = reflectance(findIndex(1080));
% 
%     % 55. R1506: 1.51-µm reflectance
%     spectral_params.R1506 = reflectance(findIndex(1506));
% 
%     % 56. R2529: 2.53-µm reflectance
%     spectral_params.R2529 = reflectance(findIndex(2529));
% 
%     % 57. BD2600: 2.6-µm H2O band depth
%     BD2600_ratio = computeBDRatio(wavelengths, reflectance, 2530, 2630, 2600);
%     spectral_params.BD2600 = 1 - BD2600_ratio;

    % 58. IRR2: IR ratio 2
    spectral_params.IRR2 = reflectance(findIndex(2530)) / reflectance(findIndex(2210));

%     % 59. IRR3: IR ratio 3
%     spectral_params.IRR3 = reflectance(findIndex(3500)) / reflectance(findIndex(3390));
% 
%     % 60. R3920: 3.92-µm reflectance
%     spectral_params.R3920 = reflectance(findIndex(3920));
end


function BDratio = computeBDRatio(wavelengths, reflectance, lambdaS, lambdaL, lambdaC)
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
end

function RB = computeRB(wavelengths, reflectance, lambdaS, lambdaL, lambdaC)
    % 找到对应波长点的索引
    idxS = findClosestIndex(wavelengths, lambdaS);
    idxL = findClosestIndex(wavelengths, lambdaL);
    idxC = findClosestIndex(wavelengths, lambdaC);
    % 计算RCXXXX
    slope = (reflectance(idxL) - reflectance(idxS)) / (wavelengths(idxL) - wavelengths(idxS)); % 计算连续统拟合（基于锚点波长）
    intercept = reflectance(idxS) - slope * wavelengths(idxS);
    RC = slope * wavelengths(idxC) + intercept;
    RB = (RC - reflectance(idxC)) / RC;    % 计算 RBXXXX
end

function R_RC_ratio = computeRRCratio(wavelengths, reflectance, lambdaS, lambdaL, lambdaC)
    % 找到对应波长点的索引
    idxS = findClosestIndex(wavelengths, lambdaS);
    idxL = findClosestIndex(wavelengths, lambdaL);
    idxC = findClosestIndex(wavelengths, lambdaC);
    % 计算RCXXXX
    slope = (reflectance(idxL) - reflectance(idxS)) / (wavelengths(idxL) - wavelengths(idxS)); % 计算连续统拟合（基于锚点波长）
    intercept = reflectance(idxS) - slope * wavelengths(idxS);
    RC = slope * wavelengths(idxC) + intercept;
    R_RC_ratio = reflectance(idxC) / RC;    % 计算 
end

function idx = findClosestIndex(array, value)
    % 找到数组中最接近目标值的索引
    [~, idx] = min(abs(array - value));
end


% function BD = computeBandDepthWithEnvelope(wavelengths, reflectance, lambdaC)
%     % 计算带深度 BD(lambdaC) 基于局部包络线
%     % 输入：
%     % wavelengths: 波长列向量
%     % reflectance: 反射率列向量
%     % lambdaC: 中心波长
%     % 输出：
%     % BD: 带深度值
% 
%     % 确保波长和反射率大小一致
%     if length(wavelengths) ~= length(reflectance)
%         error('波长和反射率大小不一致！');
%     end
% 
%     % 找到中心波长点的索引
%     centerIdx = findClosestIndex(wavelengths, lambdaC);
% 
%     % 寻找中心波长左侧最近的局部极大值 (短波长点)
%     leftIdx = findLocalMaximum(wavelengths, reflectance, 1, centerIdx - 1);
% 
%     % 寻找中心波长右侧最近的局部极大值 (长波长点)
%     rightIdx = findLocalMaximum(wavelengths, reflectance, centerIdx + 1, length(wavelengths));
% 
%     % 获取短波长点和长波长点的波长和反射率
%     lambdaS = wavelengths(leftIdx);
%     lambdaL = wavelengths(rightIdx);
%     RS = reflectance(leftIdx);
%     RL = reflectance(rightIdx);
% 
%     % 获取中心波长点的反射率和波长
%     RC = reflectance(centerIdx);
%     lambdaC_new=wavelengths(centerIdx);
% 
%     % 计算线性插值的连续统反射率 RC*
%     b = (lambdaC_new - lambdaS) / (lambdaL - lambdaS);
%     a = 1 - b;
%     RC_star = a * RS + b * RL;
% 
%     % 计算带深度 BD(lambdaC)
%     BD = 1 - RC / RC_star;
% end
% 
% function idx = findLocalMaximum(wavelengths, reflectance, startIdx, endIdx)
%     % 找到指定范围内最近的局部极大值
%     % 输入：
%     % wavelengths: 波长数组
%     % reflectance: 反射率数组
%     % startIdx: 搜索范围的起始索引
%     % endIdx: 搜索范围的结束索引
%     % 输出：
%     % idx: 局部极大值的索引
% 
%     % 确保索引范围有效
%     if startIdx > endIdx || startIdx < 1 || endIdx > length(wavelengths)
%         error('索引范围无效！');
%     end
% 
%     % 遍历范围内的点，寻找局部极大值
%     for i = startIdx:endIdx
%         if i > 1 && i < length(wavelengths) % 确保不越界
%             if reflectance(i) > reflectance(i - 1) && reflectance(i) > reflectance(i + 1)
%                 idx = i;
%                 return;
%             end
%         end
%     end
% 
%     % 如果未找到局部极大值，返回范围内的最大值索引
%     [~, idx] = max(reflectance(startIdx:endIdx));
%     idx = idx + startIdx - 1; % 调整索引
% end
