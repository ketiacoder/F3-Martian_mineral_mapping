function spectral_images = calculate_spectral_params_image(image, wavelengths)
    % 计算影像中每个像素对应的光谱参数影像 (并行处理)
    % 输入：
    % image: 三维影像数据 (行 x 列 x 波段)
    % wavelengths: 波长向量 (波段 x 1)
    % 输出：
    % spectral_images: 结构体，包含所有光谱参数影像 (每个参数对应一个影像层)

    % 检查输入影像和波长数据
    [rows, cols, bands] = size(image); % 获取影像维度
    if bands ~= length(wavelengths)
        error('影像的波段数量与波长向量长度不匹配');
    end

    % 获取光谱参数名称 (通过计算第一个像素光谱参数示例获取)
    example_params = calculate_spectral_params(wavelengths, squeeze(image(1, 1, :)));
    param_names = fieldnames(example_params);

    % 初始化光谱参数影像结构体
    spectral_images = struct();
    for i = 1:length(param_names)
        spectral_images.(param_names{i}) = zeros(rows, cols); % 每个参数是 2D 矩阵
    end

    % 转换影像为二维矩阵 (行列合并为像素索引)
    image_reshaped = reshape(image, rows * cols, bands);
    % 初始化结果数组，预分配空间
    results = zeros(rows * cols, length(param_names)); % 每行对应一个像素的所有参数
    % 开始并行池 (如果尚未启动)
    if isempty(gcp('nocreate'))
        parpool('local'); % 默认使用本地线程
        fprintf('启动并行计算...\n');
    end

    % 并行计算
    fprintf('开始并行计算光谱参数影像...\n');
    parfor pixel_idx = 1:(rows * cols)
        % 提取每个像素的光谱数据
        reflectance = squeeze(image_reshaped(pixel_idx, :));

        % 计算光谱参数
        params = calculate_spectral_params(wavelengths, reflectance');

        % 临时结果存储
        temp_result = zeros(length(param_names), 1);
        for p = 1:length(param_names)
            temp_result(p) = params.(param_names{p});
        end

        % 将结果存储到临时数组中
        results(pixel_idx, :) = temp_result;
    end

    % 将结果恢复为二维影像
    for p = 1:length(param_names)
        spectral_images.(param_names{p}) = reshape(results(:, p), [rows, cols]);
    end

    fprintf('光谱参数影像计算完成！\n');
end


