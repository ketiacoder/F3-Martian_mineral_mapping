function hyper = Hapke(r,mu0,mu1,name)
% transform 反射率-单次散射反照率
i = mu0*pi/180;
e = mu1*pi/180;
miu = cos(e);
miu_0 = cos(i);
% [Lines,Columns, L] = size(r);
% r = reshape(r,);
if strcmp(name, 'hapke')
    hyper = 1-((sqrt((miu_0+miu)^2.*(r.^2)+(1+4*miu_0*miu.*r).*(1-r))-(miu_0+miu).*r)./(1+4*miu_0*miu.*r)).*((sqrt((miu_0+miu)^2.*(r.^2)+(1+4*miu_0*miu.*r).*(1-r))-(miu_0+miu).*r)./(1+4*miu_0*miu.*r));
end

if strcmp(name, 'rehapke')
    hyper = r./(1+2.*miu.*sqrt(1-r))./(1+2.*miu_0.*sqrt(1-r));

   % kk = reshape(w',Lines,Columns,L);
% figure
% imagesc(kk(:,:,1));
% enviwrite(reshape(w',Lines,Columns,L),Lines,Columns,L,[pathname,'\region\CRISM_150band_single']);
end
