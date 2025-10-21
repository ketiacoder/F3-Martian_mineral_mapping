% load('F:\Mars-global\2025\global\code0317\scatter_2\tw3Results.mat')
% folder_path1='F:\Mars-global\2025\TW-3\data\3-match\';
% load('F:\Mars-global\2025\TW-3\data\tw3Results.mat');
% folder_path1='F:\Mars-global\2025\MICA\match\';
% load('F:\Mars-global\2025\MICA\scatter\MICAResults.mat');
folder_path1 = 'I:\17N-30N\output\match\';
folder_path1 = 'I:\30S-0\output\match\';
for i = 819%1:length(Results)
    ID=Results(i).ID;row_data = {ID};  % 第一个单元写 ID
    load([folder_path1,ID(1:11), '_fullmatch.mat']);
    new_lib = fullmatch(1).new_lib;wavelengths=fullmatch(1).wave;wavelengths=wavelengths(77:end);

    for j = 1:length(Results(i).matches)
        minerals_in_match = Results(i).matches(j).minerals;       
        for k = 1:length(minerals_in_match)
            if minerals_in_match(k).SAD1==999
                continue;
            end
            spec_average = minerals_in_match(k).average_spectrum_smooth;
            spec = minerals_in_match(k).ratio_spectrum_smooth;
            pos=find(strcmp({new_lib.name}, minerals_in_match(k).mineral_name));
            cor1=minerals_in_match(k).s_SAD_1(pos);cor2=minerals_in_match(k).s_SAD_2(pos);
            cor3=minerals_in_match(k).SAD_1(pos);cor4=minerals_in_match(k).SAD_2(pos);
            logic_0509=false;
            zcr_rate1 = zeroCrossRate(spec_average);zcr_rate2 = zeroCrossRate(spec);
            [logic, logic_spec,ab_Prominence,ab_Prominence2,absorption_positions_1,absorption_average_1] = match_1(wavelengths, spec, spec_average, minerals_in_match(k).mineral_name, new_lib,cor1,cor2,cor3,cor4,zcr_rate1,zcr_rate2);
            if zcr_rate2 < 0.1 && logic && ((cor1>-0.1 && cor3>-0.1) || (cor1>0.5 && cor3>-0.5))
                logic_0509=true;
            end
            if zcr_rate2 > 0.1 || (logic==0)
                if zcr_rate1 < 0.09 && (cor2>0.8 || cor4>0.8) && logic_spec && (cor1>-0.1 && cor3>-0.1) 
                    logic_0509=true;
                end
            end

            Results(i).matches(j).minerals(k).zcr_rate1=zcr_rate1;
            Results(i).matches(j).minerals(k).zcr_rate2=zcr_rate2;
            Results(i).matches(j).minerals(k).logic_0509=logic_0509;
            Results(i).matches(j).minerals(k).absorption_positions_1=absorption_positions_1;
            Results(i).matches(j).minerals(k).absorption_average_1=absorption_average_1;
            Results(i).matches(j).minerals(k).ab_Prominence=ab_Prominence;
            Results(i).matches(j).minerals(k).ab_Prominence2=ab_Prominence2;
%             logic_1=false;
%             SAD_1=zeros(31,1);SAD_2=zeros(31,1);s_SAD_1=zeros(31,1);s_SAD_2=zeros(31,1);sim_scores = zeros(31, 1);
%             for ii=1:31
%                 lib_ratio = new_lib(ii).ratio;lib_ratio=lib_ratio(77:end);
%                 SAD_1(ii) = spectral_angle(lib_ratio,spec);
%                 SAD_1(ii) = corr(lib_ratio,spec);
%                 [~, left3] = min(abs(wavelengths - 2.1));
%                 lib_ratio_enhance = lib_ratio.^3;spec_enhance=spec.^3;
%                 a=spectral_angle(lib_ratio_enhance(left3:end),spec_enhance(left3:end));
%                 b=spectral_angle(lib_ratio_enhance(1:left3),spec_enhance(1:left3));
%                 a=corr(lib_ratio_enhance(left3:end),spec_enhance(left3:end));
%                 b=corr(lib_ratio_enhance(1:left3),spec_enhance(1:left3));
%                 s_SAD_1(ii)=0.8*a+0.2*b;
%                 lib_spectrum = new_lib(ii).spec_new;lib_spectrum=lib_spectrum(77:end);
%                 SAD_2(ii) = spectral_angle(lib_spectrum,spec_average);
%                 SAD_2(ii) = corr(lib_spectrum,spec_average);
%                 lib_spectrum_enhance = lib_spectrum.^3;spec_average_enhance=spec_average.^3;
%                 c=spectral_angle(lib_spectrum_enhance(left3:end),spec_average_enhance(left3:end));
%                 d=spectral_angle(lib_spectrum_enhance(1:left3),spec_average_enhance(1:left3));
%                 c=corr(lib_spectrum_enhance(left3:end),spec_average_enhance(left3:end));
%                 d=corr(lib_spectrum_enhance(1:left3),spec_average_enhance(1:left3));
%                 s_SAD_2(ii) = 0.8*c+0.2*d;
%             end
% 
%             %%%%%%%%%%%%%%%%%%%%%%%%
%             [end_sam_rank,sam_index1] = sort(SAD_1);
%             [s_end_sam_rank,sam_index2] = sort(s_SAD_1);
% %             A=SAD_1(pos)-end_sam_rank(1);B=s_SAD_1(pos)-s_end_sam_rank(1);
%             rank_1 = find(sort(SAD_1, 'ascend') == SAD_1(pos), 1);
%             s_rank_1 = find(sort(s_SAD_1, 'ascend') == s_SAD_1(pos), 1);
% 
%             [end_sam_rank2,sam_index3] = sort(SAD_2);
%             [s_end_sam_rank2,sam_index4] = sort(s_SAD_2);
% %             C=SAD_2(pos)-end_sam_rank2(1);D=s_SAD_2(pos)-s_end_sam_rank2(1);
%             rank_2 = find(sort(SAD_2, 'ascend') == SAD_2(pos), 1);
%             s_rank_2 = find(sort(s_SAD_2, 'ascend') == s_SAD_2(pos), 1);
%             
%             [logic_ratio, logic_spec] = match_1(wavelengths, spec, spec_average, minerals_in_match(k).mineral_name, new_lib);
%             logic_2= (logic_ratio || logic_spec);
%             if logic_2                
%                 if (SAD_1(pos)>0.8 && s_SAD_1(pos)>0.75) || (SAD_2(pos)>0.8 && s_SAD_2(pos)>0.75)%(s_SAD_1(pos)-s_end_sam_rank(1)<0.005) %&& (ismember(SAD_1(pos), mink(SAD_1, 5)))) %|| ismember(s_SAD_1(pos), mink(s_SAD_1, 5)))
%                     logic_1=true;
%                 end
%                 if (s_SAD_1(pos)>0.84 && SAD_1(pos)>-0.1) || (s_SAD_2(pos)>0.84 && SAD_2(pos)>-0.1)
%                     logic_1=true;
%                 end
%                 
%             end
% 
% 
% 
% %             [logic_ratio, logic_spec] = match_1(wavelengths, spec, spec_average, minerals_in_match(k).mineral_name, new_lib);
% 
%             Results(i).matches(j).minerals(k).logic_ratio=logic_ratio;
%             Results(i).matches(j).minerals(k).logic_spec=logic_spec;
%             Results(i).matches(j).minerals(k).logic_1=logic_1;
%             Results(i).matches(j).minerals(k).logic_2=logic_2;
%             Results(i).matches(j).minerals(k).SAD_1=SAD_1;
%             Results(i).matches(j).minerals(k).s_SAD_1=s_SAD_1;
%             Results(i).matches(j).minerals(k).SAD_2=SAD_2;
%             Results(i).matches(j).minerals(k).s_SAD_2=s_SAD_2;
%             Results(i).matches(j).minerals(k).rank_1 = rank_1;
%             Results(i).matches(j).minerals(k).s_rank_1 = s_rank_1;
%             Results(i).matches(j).minerals(k).rank_2=rank_2;
%             Results(i).matches(j).minerals(k).s_rank_2=s_rank_2;
% %             Results(i).matches(j).minerals(k).A=A;
% %             Results(i).matches(j).minerals(k).B=B;
% %             Results(i).matches(j).minerals(k).C=C;
% %             Results(i).matches(j).minerals(k).D=D;
        end
    end
end

header = {'ID', 'name', 'logic_0509','zcr_rate1', 'zcr_rate2'};
all_rows = cell(1, length(header));
all_rows(1, :) = header;  % 添加表头
row_idx = 2;  % 从第2行开始写数据
data_rows = {};
for i = 1:length(Results)
    ID=Results(i).ID;
    load([folder_path1,ID(1:11), '_fullmatch.mat']);
    new_lib = fullmatch(1).new_lib;wavelengths=fullmatch(1).wave;wavelengths=wavelengths(77:end);
    if i==3 || i==9 || i==17 || i==22
        continue;
    end
    for j = 1:length(Results(i).matches)
        minerals_in_match = Results(i).matches(j).minerals;       
        for k = 1:length(minerals_in_match)
            if isempty(fieldnames(minerals_in_match)) || minerals_in_match(k).SAD1==999
                continue;
            end
            name=minerals_in_match(k).mineral_name;
            logic_0509=minerals_in_match(k).logic_0509;
            zcr_rate1=minerals_in_match(k).zcr_rate1;
            zcr_rate2=minerals_in_match(k).zcr_rate2;
                       
            all_rows(row_idx, :) = {ID, name, logic_0509,zcr_rate1, zcr_rate2};
            row_idx = row_idx + 1;
            data_rows(end+1, :) = {ID, name, logic_0509,zcr_rate1, zcr_rate2};
        end
    end
end
T = cell2table(data_rows, 'VariableNames', header);
writetable(T,  'F:\Mars-global\2025\MICA\Results1-3.xlsx');
% writecell(all_rows, writeexcel_path);