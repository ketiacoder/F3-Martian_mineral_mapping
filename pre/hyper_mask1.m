%% 最小内接矩形，找出起始点
function [hyper_mask,mask,lines_1,samples_1,envi_x0,envi_y0] = hyper_mask1(hyper,lines,samples)

% mask
band1 = hyper(:,:,1);
mask = ones(size(band1));
mask(band1==-0.0001)=0;
% rectangle
[x0,x1,y0,y1] = hyper_rectangle(mask,lines,samples);
lines_1 = x1-x0+1;
samples_1 = y1-y0+1;
hyper_mask = hyper(x0:x1,y0:y1,:);
mask = mask(x0:x1,y0:y1,:);

% envi中应该导入的偏移量
envi_x0=-(y0-1);
envi_y0=-(x0-1);

end




% %remove bands
% hyper = hyper(:,:,1:300); %CRISM通常采用0.4~2.5um的波段
% bands = 300;
% temp_bands = bands;
% delete_band = [];
% for l=1:bands
%     band_X = hyper(:,:,l);
%     abnormal_pixel = band_X(mask==1)<0;
%     if sum(abnormal_pixel)>0
%         delete_band = [delete_band,l];
%         temp_bands = temp_bands-1;
%     end
% end
% hyper(:,:,delete_band)=[]; %去掉有异常的波段
% bands = temp_bands;
% 
% outpath='F:\synth\CRISM\pre\frt9326\';
% str='frt9326';
% hyper=permute(hyper,[2,1,3]);
% [samples, lines, bands] = size(hyper);
% % for writeout
% enviwrite(hyper,  samples, lines , bands, [outpath,str]);


