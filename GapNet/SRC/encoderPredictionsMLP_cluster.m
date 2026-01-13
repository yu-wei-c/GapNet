function [Z_cluster, X_cluster, mask_cluster, X_cluster_generated, Y_cluster, indexes_cluster, testset_indexes_cluster] = encoderPredictionsMLP_cluster(netD,netE,mbq,cluster,testset_integers, grid_x, grid_y)
    reset(mbq);
    X_cluster = [];
    Z_cluster = [];
    Y_cluster = [];
    indexes_cluster = [];
    testset_indexes_cluster = [];
    X_cluster_generated = [];
    mask_cluster = [];
    counter = 0;
    % Loop over mini-batches to get the original data and generated data
    while hasdata(mbq)
        counter = counter + 1;
        [X_individual, Y_individual, mask_gapnet, mask_missing_channel] = next(mbq);
        
        X_input = X_individual;
        X_input(mask_missing_channel == 0) = 0;
    
        % Forward through encoder.
        %Z_individual = predict(netE,X_individual,Outputs='latentOuput');
        [Z_individual,mu,logSigmaSq] = predict(netE,X_input);
    
        cluster_index = [];
        for i = 1:size(mu,2)
            mu_individual = mu(:, i);
            % % % mu_x = mu_individual(1);
            % % % mu_y = mu_individual(2);
            % % % cluster_x_start = cluster(1);
            % % % cluster_x_end = cluster(2);
            % % % cluster_y_start = cluster(3);
            % % % cluster_y_end = cluster(4);

            polygen_cluster = get_mask_of_polygon(grid_x, grid_y, cluster);

            %if mu_individual(1) > cluster(1) && mu_individual(2) > cluster(3) && mu_individual(1) < cluster(2) && mu_individual(2) < cluster(4)
            if is_point_in_polygon(mu_individual, grid_x, grid_y, polygen_cluster)
                cluster_index = cat(1, cluster_index, i);
            end
        end
        if isempty(cluster_index)
            continue
        end
        Z_cluster = cat(2,Z_cluster,extractdata(mu(:, cluster_index)));
        X_cluster = cat(2,X_cluster,X_individual(:, cluster_index));
        X_cluster_generated = cat(2,X_cluster_generated,predict(netD, mu(:, cluster_index)));
        mask_cluster = cat(2,mask_cluster, mask_missing_channel(:, cluster_index));

        Y_individual = extractdata(gather(Y_individual));
        Y_cluster = cat(2,Y_cluster,Y_individual(cluster_index));
        indexes_cluster = cat(2,indexes_cluster, testset_integers((counter - 1)*mbq.MiniBatchSize + cluster_index));
        testset_indexes_cluster = cat(2,testset_indexes_cluster, (counter - 1)*mbq.MiniBatchSize + cluster_index');
    end
end