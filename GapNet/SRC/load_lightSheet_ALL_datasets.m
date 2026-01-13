function [X, Y] = load_lightSheet_ALL_datasets(data, subs, cell_types)
    file_path_base = [pwd filesep 'datasets' filesep data];
    if isfile([file_path_base filesep 'lightSheetDataMLP.mat'])
        data = load([file_path_base filesep 'lightSheetDataMLP.mat']);
        X = data.X;
        Y = data.Y;
        return
    end
    r = 0:10:200;
    dim = '_CXCL12.csv';
    %subs = {'OP1', 'OP2','OP3', 'YP3', 'YP4', 'YP5'};
    X = [];
    Y = "";
    counter = 1;
    for i = 1:length(subs)
        r_counter = 1;
        for j = 1:length(r)
            resultFile = [file_path_base filesep subs{i} '_dist_' dim '_' num2str(r(j)) '.mat'];
            data = load(resultFile);
            
            data_mat = squeeze(cell2mat(struct2cell(data.distances)));

            % construct input data X
            for k = 1:length(cell_types)
                X(r_counter+k-1, counter:counter + length(data.distances) - 1) = data_mat(k, :);
            end
            r_counter = r_counter + length(cell_types);
            % % % X(r_counter, counter:counter + length(data.distances) - 1) = data_mat(1, :);
            % % % X(r_counter+1, counter:counter + length(data.distances) - 1) = data_mat(2, :);
            % % % X(r_counter+2, counter:counter + length(data.distances) - 1) = data_mat(3, :);
            % % % X(r_counter+3, counter:counter + length(data.distances) - 1) = data_mat(4, :);
            % % % X(r_counter+4, counter:counter + length(data.distances) - 1) = data_mat(5, :);
            % % % r_counter = r_counter + 5;
            % fill zero 
            %X(6:28, j, 1, counter:counter + length(data.distances) - 1) = 0;

            % construct labels Y
            sub = subs{i};
            Y(1, counter:counter + length(data.distances) - 1) = sub(1);
            Y(2, counter:counter + length(data.distances) - 1) = sub;
            Y = categorical(Y);
        end
        counter = counter + length(data.distances);
        %X(:, 22:28, 1, counter:counter + length(data.distances) - 1) = 0;
    end
    save([file_path_base filesep 'lightSheetDataMLP.mat'], "X", "Y", "-v7.3");
end