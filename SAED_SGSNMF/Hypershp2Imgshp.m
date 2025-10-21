function [abd_Imgshp] = Hypershp2Imgshp(abd_Hypershp, lines, samples, CN)

%%
abd_Imgshp = zeros(lines,samples,CN);

% reshape abd
for i=1:lines
    for j=1:samples
        for c=1:CN
            abd_Imgshp(i,j,c)=abd_Hypershp(c,(i-1)*samples+j);
        end
    end
end
