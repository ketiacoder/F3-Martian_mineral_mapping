function max_zcr_rate = zeroCrossRate(y, method)
    if nargin < 2
        method = 'linear';
    end
    y = y(:);
    % Step 1: 去趋势
    switch method
        case 'linear'
            y_detrend = detrend(y, 'linear');
        case 'movmean'
            y_smooth = smooth(y, 15);  % 可调窗口
            y_detrend = y - y_smooth;
        otherwise
            error('未知去趋势方法');
    end   
    % Step 2: 去偏移（居中）
    q = quantile(y_detrend, [0.025, 0.975]);
    y_inrange = y_detrend(y_detrend >= q(1) & y_detrend <= q(2));
    y_centered = y_inrange - mean(y_inrange);         % 去掉偏移
    % Step 3: 近似零交叉检测（设置小阈值 delta）
    % 预设 delta 值
    deltas = [0, 0.01, 0.02, 0.03, 0.04, 0.05] .* (max(y_inrange) - min(y_inrange));
    zcr_rates = zeros(size(deltas)); 
    for i = 1:length(deltas)
        delta = deltas(i);
        signs = sign(y_centered + delta) - sign(y_centered - delta);
        zcr = sum(diff(signs) ~= 0);  % 计算符号变化次数
        zcr_rates(i) = zcr / length(y_centered);  % 零交叉率
    end
    [max_zcr_rate, max_idx] = max(zcr_rates);
    best_delta = deltas(max_idx);
end