function [shang1,xia1,zuo1,you1] = hyper_rectangle(image,lines,samples)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
contour = bwperim(image);  
temp_contour = contour;
temp_contour(contour==1) = 0;
temp_contour(contour==0) = 1;
M=temp_contour;      

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
a=lines;              % the height
b=samples;              % the width

shang=0;
xia=0;
zuo=0;
you=0;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for i=1:a;
    for j=1:b;
        if M(i,j)==0;
            shang=i;
            break
        end
    end
    if shang~=0;
        break;
    end
end

for i=1:a;
    for j=1:b;
        if M(a+1-i,j)==0;
            xia=a+1-i;
            break;
        end
    end
    if xia~=0;
        break;
    end
end

for j=1:b;
    for i=1:a;
        if M(i,j)==0;
            zuo=j;
            break;
        end
    end
    if zuo~=0;
        break;
    end
end

for j=1:b;
    for i=1:a;
        if M(i,b+1-j)==0;
            you=b+1-j;
            break;
        end
    end
    if you~=0;
        break;
    end
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
shx=round((shang+xia)/2);     % center
zy=round((zuo+you)/2);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
shang1=shx-1;
xia1=shx+1;
zuo1=zy-1;
you1=zy+1;

flags=0;
flagx=0;
flagz=0;
flagy=0;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
while 1;
    if flags==0;
        for j=zuo1+1:you1-1;
            if M(shang1,j)==0;
                flags=1;
            end
        end
        if flags==0;
            shang1=shang1-1;
        end
    end
    
    if flagx==0;
        for j=zuo1+1:you1-1;
            if M(xia1,j)==0;
                flagx=1;
            end
        end
        if flagx==0;
            xia1=xia1+1;
        end
    end
    
    if flagz==0;
        for i=shang1+1:xia1-1;
            if M(i,zuo1)==0;
                flagz=1;
            end
        end
        if flagz==0;
            zuo1=zuo1-1;
        end
    end
    
    if flagy==0;
        for i=shang1+1:xia1-1;
            if M(i,you1)==0;
                flagy=1;
            end
        end
        if flagy==0;
            you1=you1+1;
        end
    end
    
    if (flags==1)&&(flagx==1)&&(flagz==1)&&(flagy==1)
        break;
    end
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

shang1 = shang1+1;
xia1 = xia1-1;
zuo1=zuo1+1;
you1 = you1-1;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% for j=1:b;
%     M(shang,j)=0;
%     M(xia,j)=0;
% end
% 
% for i=1:a;
%     M(i,zuo)=0;
%     M(i,you)=0;
% end
% 
% for j=zuo1:you1;
%     M(shang1,j)=0;
%     M(xia1,j)=0;
% end
% 
% for i=shang1:xia1;
%     M(i,zuo1)=0;
%     M(i,you1)=0;
% end
% 
% 
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% figure;
% imshow(M);

