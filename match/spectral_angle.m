function angle = spectral_angle(curve1, curve2)
    if length(curve1) ~= length(curve2)
        error('两条曲线的长度必须相同');
    end
    numerator = dot(curve1, curve2);
    denominator = norm(curve1) * norm(curve2);
    angle = acos(numerator / denominator);
end