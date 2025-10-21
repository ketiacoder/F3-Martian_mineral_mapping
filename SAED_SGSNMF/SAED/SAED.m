function [CN,A_SAED,S_SAED] = SAED(Y)
% Y -- [row,col,L] HSI image
% M -- maximum endmember number
% A_SAED -- [L, CN] output endmember spectral matrix
% S_SAED -- [CN, row*col] output abundance matrix

tic;
[row, col, L] = size(Y);
N = row*col;
X = max(reshape(double(Y),N,L),eps)';
M = 12;




%% ******************* Compared methods ******************** %%
% [A_ATGP,index] = hyperAtgp(X,M);
% S_ATGP = fcls(A_ATGP,X);
% RMSE_ATGP = sqrt(sum((A_ATGP * S_ATGP - X).^2)); 
% fprintf('ATGP_SAD estimated:\n');
% Sam_ATGP = sam(A,A_ATGP); 
% [A_vca,~] = hyperVca(X,M);
% S_vca = fcls(A_vca,X);
% RMSE_vca = sqrt(sum((A_vca * S_vca - X).^2)); 
% fprintf('VCA_SAD estimated:\n');
% Sam_vca = sam(A,A_vca);

%% ******************* Parameter Setting ******************** %%
para.Y = Y;           % 3D HSI row*col*L
para.X = X;           % 2D HSI L*N_pixels
para.Mmax = M;       % the maximum number of endmembers
para.r = 3;           % the size of superpixels
para.verbose = 0; 
para.saveimage = 1; 
% fprintf('Saliency parameter setting:\n');disp(para);

%% *********** Saliency-based endmember detection *********** %%
A_SAED = SAED_func(para); % main function 
S_SAED = fcls1(A_SAED,X);
CN = size(A_SAED,2);

% % RMSE_SED = sqrt(sum((A_SAED * S_SAED - X).^2)); 
% % S_SAED = reshape(S_SAED',row,col,size(A_SAED,2));

% % save(['results\','A_SAED.mat'],'A_SAED');
% % save(['results\','S_SAED.mat'],'S_SAED');
% 
% 
% if para.verbose == 1 
%     for i = 1 : size(A_SAED,2)
%        figure;axis off;axis image; set(gcf,'visible','off');
%        imagesc(S_SAED(:,:,i),[0,1]);drawnow;
%        saveas_center(gcf,['results','\','S_',num2str(i),'.tif'], row, col); 
%     end
%     figure;plot(A_SAED);set(gcf,'visible','off');drawnow;
%     saveas(gcf,['results','\','A_SAED.tif'])
% end

% % Sam_SED = sam(A,A_SAED);
% 
% fprintf('ATGP     VCA        SED\n'); fprintf('%4.4f \t %4.4f \t %4.4f\n ', sum(RMSE_ATGP(:)), sum(RMSE_vca(:)), sum(RMSE_SED(:)));
% figure('units','normalized','position',[0.25,0.1,0.5,0.3]); 
% subplot_tight(1, 3, 1,[.1 .05]);plot(A);axis([0 L 0 1]);title('Ref.','fontsize',8); hold on;
% subplot_tight(1, 3, 2,[.1 .05]);plot(A_ATGP);axis([0 L 0 1]);title('ATGP.','fontsize',8); hold on;
% subplot_tight(1, 3, 3,[.1 .05]);plot(A_SAED);title('SED.','fontsize',8);axis([0 L 0 1]);
% drawnow;
% saveas(gcf,['results','\','Spectra_SAED.tif']);















