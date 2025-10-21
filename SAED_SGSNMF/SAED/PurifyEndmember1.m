function [a, A]  = PurifyEndmember1 (X)
    %   find the winner point in winner superpixel;
    [u,~,~] = svds(X,1); 
    %   delete outliers
    SAD = acos(min(max(X'* abs(u)./(sqrt(sum(X.^2))'.*norm(u,2)),0),1));
    [dis, disindex] = sort(SAD,'ascend'); 
    A = X(:,disindex(dis <= mean(SAD))); %% remove outliers
    % the new endmember a
    [u,~,~] = svds(A,1); 
    factor = sum(sqrt(sum(A.^2)))/size(A,2);
    a = abs(u)*factor;    
end

