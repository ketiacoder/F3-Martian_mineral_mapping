function [A] = SAED_func(para)
%==========================================================================
% Input:  para.X         -  L*N hyperspectrtal data;
%         para.Y         -  row*col*N hyperspectrtal data; 
%         para.M         -  the number of endmembers
%         para.verbose   -  1- display mid-results, and 0 - otherwise  
%         para.saveimage -  1- save mid-results, and 0 - otherwise
%         para.r         -  the predefined radius of FOA
%
%
% 
% Output: W  -  L*M estimated endmember matrix obtained by SED

%
% Copyright (C) 2018, Xinyu Wang (wangxinyu@whu.edu.cn)
%                     Yanfei Zhong (zhongyanfei@whu.edu.cn)
%                     Wuhan university
%                     All rights reserved.
%==========================================================================
    X = para.X;
    Y = para.Y;
    [row,col,L] =size(Y);
    [~,N] =size(X);
     
% Step 1- Generate superpixel priors
    [l, nk ,~] = slic_HSI1(Y, ceil(N /para.r^2), 0.1);
%     figure; axis on; histogram(nk','Normalization','count');hold on;
%     xlabel(['No. of pixels'],'fontsize',12); hold on;
%     ylabel(['No. of superpxiels'],'fontsize',12); hold on;
%     title([ 'The average size of superpixels = ', num2str(para.r)],'fontsize',12); hold on;
%     drawnow;
% %     saveas(gcf,['results','\',num2str(para.r),'_histogram.tif']);
    l = reshape(l,1,N); % labels of SLIC superpixels
    IR = -ones(size(l));
    P = length(nk); % the number of SLIC superpixels
    for k = 1 : para.Mmax
        % Step 2- Initialization
        if k == 1
            [~,disindex]= sort((sum(X.^2)),'descend');
             A(:,1) = X(:,disindex(1));
             A(:,2) = X(:,disindex(N));
%              fprintf('itration      Res      Top_sp       Top_p        ratio       nk\n');
        end
        
       % Step 3-Generate AAs as visual inputs
        S = (A.'*A) \A.' * X;
        V_k = max(S-1,0)+ max(-S,0); % P1
        V_s = abs(ones(1,size(X,2))-sum(S,1)); % P2 
        V_r = sqrt(sum((X - A*S).^2,1)); % P3
        
       % Step 4-Generating saliency maps
        % location based saiency map
        V = [mat2gray(V_k); mat2gray(V_s); mat2gray(V_r)]; 
        [V, C] = maxNormlizeLocalmax1(V, row, col);
        V(:, IR==1) = 0; 
        C(IR==1) = 0;
        % object-based salency map
        Dp = zeros(1,P);
        D  = zeros(size(C));
        for i = 1:N
            Dp(l(i)) = Dp(l(i)) + C(i);  
        end
        Dp = Dp./nk;
        for i =1:N
            D(i) = Dp(l(i));
        end
        % find the winner superpxiel
        D_win = max(Dp);
        l_win = find(Dp == D_win);
        nk_win = nk(l_win);  
        

% %         % Plot saliency maps
% %         if para.verbose 
% %             K_v = size(V,1);
% %             V_2D = reshape(V.',row,col,K_v);
% %             C_2D = reshape(C,row,col);
% %             D_2D = reshape(D,row,col);
% %             % plot V
% %             figure('units','normalized','position',[0.25,0.55,0.5,0.35]);
% %             for i = 1 : K_v
% %                 subplot_tight(2, K_v, i,[.05 .05]);imagesc(V_2D(:,:,i)); 
% %                 axis image;axis off;hold on;
% %             end
% %             % plot C and D   
% %             subplot_tight(2, K_v, K_v + 1,[.05 .05]); 
% %             imagesc(C_2D); axis image;axis off;hold on;
% %             [r_i,c_i] = find(C_2D == max(C_2D(:))); plot(c_i(1),r_i(1),'*r');
% %             subplot_tight(2, K_v, K_v + 2,[.05 .05]);
% %             imagesc(D_2D); axis image;axis off;hold on;
% %             [r_i,c_i] = find(D_2D == max(D_2D(:))); plot(c_i(1),r_i(1),'*r'); 
% %             drawnow;        
% %         end
        
% %         % Save saliency maps
% %         if  para.saveimage
% % %             Path_str = ['results','\',num2str(k)];  mkdir(Path_str);
% %             K_v = size(V,1);
% %             V_2D = reshape(V.',row,col,K_v);
% %             C_2D = reshape(C,row,col);
% %             D_2D = reshape(D,row,col);
% %             for i = 1 : K_v
% %                figure;axis off;axis image; set(gcf,'visible','off');
% %                imagesc(V_2D(:,:,i),[0,max(V_2D(:))]);drawnow;
% % %                saveas_center(gcf,[Path_str,'\','V',num2str(i),'.tif'], row, col); 
% %             end
% %             % Location-based salency map
% %             figure;axis off;axis image; set(gcf,'visible','off');
% %             imagesc(C_2D);drawnow;
% % %             saveas_center(gcf,[Path_str,'\','C.tif'], row, col);
% %             figure;axis off;axis image; set(gcf,'visible','on');
% %             imagesc(C_2D);hold on;[r_i,c_i] = find(C_2D == max(C_2D(:)));  
% %             plot(c_i(1),r_i(1),'o','Color','red','LineWidth',1.4); drawnow;
% % %             saveas_center(gcf,['results','\','C_',num2str(k),'.tif'], row, col);
% %             % OSP map
% %             OSP = V_2D(:,:,end);
% %             figure;axis off;axis image; set(gcf,'visible','on');
% %             imagesc(OSP);hold on;[r_i,c_i] = find(OSP == max(OSP(:))); 
% %             plot(c_i(1),r_i(1),'o','Color','red','LineWidth',1.4); drawnow;
% % %             saveas_center(gcf,['results','\','OSP_',num2str(k),'.tif'], row, col);        
% %             % Object-based salency map
% %             figure;axis off;axis image; set(gcf,'visible','off');
% %             imagesc(D_2D);drawnow;
% % %             saveas_center(gcf,[Path_str,'\','D.tif'], row, col);
% %             figure;axis off;axis image; set(gcf,'visible','on');
% %             imagesc(D_2D);hold on; [r_i,c_i] = find(D_2D == max(D_2D(:))); 
% %             plot(round(mean(c_i)),round(mean(r_i)),'o','Color','red','LineWidth',1.4); drawnow;
% % %             saveas_center(gcf,['results','\','D_',num2str(k),'.tif'], row, col);
% %         end 
       
       % Step 5-Stop conditions
        % #1 ratio c_win/d_win
        C_nk = sort(C,'descend'); 
        C_win = sum(C_nk(1:nk_win))/nk_win;
        T1(k) = C_win/D_win;
        
        %#2  RMSE
        T2(k) = norm(V_r(l == l_win),'fro')/sqrt(nk_win*L)/max(X(:)); 
%         fprintf('%6g\t    %6.4f\t    %6.4f\t    %6.4f\t     %6.4f\t    %4g\t \n', k, T2(k), D_win, C_win, T1(k), nk_win);
         
        if k > 4
            if T1(k) > 2  %&& T2(k) - T2(k-1)< 1e-3
                fprintf('There is no salient object in scene\n');
%                 fprintf('The number of endmembers = %4g \t  \n', k-1);
% %                 % plot ratio
% %                 figure('units','normalized','position',[0.7,0.2,0.2,0.3]); bar(T1); hold on;
% %                 xlabel(['iter'],'fontsize',10); hold on;
% %                 ylabel(['tol'],'fontsize',10); hold on;
% %                 plot([0,k+2],[2, 2],'r-','LineWidth',1); drawnow; 
% %                 saveas(gcf,['results','\','tol.tif']);
                break;
            end
       
            if T2(k) < 1e-3
                fprintf('The HSI can be well reconstructed by current A\n');
                fprintf('The number of endmembers = %4g \t  \n', k-1);
% %                 % plot ratio
% %                 figure('units','normalized','position',[0.7,0.2,0.2,0.3]); bar(T1); hold on;
% %                 xlabel(['iter'],'fontsize',10); hold on;
% %                 ylabel(['tol'],'fontsize',10); hold on;
% %                 plot([0,k+2],[2, 2],'r-','LineWidth',1); drawnow; 
% %                 saveas(gcf,['results','\','tol.tif']);
                break;
            end
        end
        
       %Step 6 purify the endmember signatures, when obious objects exist
       [a_win,X_win]  = PurifyEndmember1 (X(:,l==l_win)); 
       IR(l==l_win) = 1; 
       A(:,k) = a_win;
       
% %        if para.verbose
% %             figure('units','normalized','position',[0.25,0.1,0.5,0.35]);
% %             subplot_tight(1, 2, 1,[.05 .05]);plot(X_win);title(['Xmax No. ', num2str(k)],'fontsize',8);axis([0 L 0 1]);hold on;
% %             subplot_tight(1, 2, 2,[.05 .05]);plot(a_win);title(['Endmember No. ', num2str(k)],'fontsize',8);axis([0 L 0 1]);
% %             drawnow;
% %        end
    end   
end

