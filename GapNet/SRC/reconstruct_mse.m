function mse_x = reconstruct_mse(x_points, target_points, cell_types)
mse_x = [];
dim = 21;
idx_bound = dim*length(cell_types);

for i = 1:length(cell_types)
    idx_type = i:length(cell_types):idx_bound;
    reconstructed_x = x_points(idx_type, :);
    reconstructed_y = target_points(idx_type, :);
    mse_x(i) = l2loss(reconstructed_x, reconstructed_y);
end

% % % 
% % % % CXCL -> idx 1
% % % idx_cxcl = 1:5:105;
% % % reconstructed_x = x_points(idx_cxcl, :);
% % % reconstructed_y = target_points(idx_cxcl, :);
% % % mse_x(1) = l2loss(reconstructed_x, reconstructed_y);
% % % % this l2loss with default settings (batch-size of NormalizationFactor and
% % % % sum of reduction) is known as the mean squared error (MSE).
% % % % "batch-size": Normalize the loss by dividing it by the number of observations in Y.
% % % % "sum": Sum all of the elements in the array of loss values. In this case, the output loss is scalar.
% % % 
% % % % Bone -> idx 2
% % % idx_bone = 2:5:105;
% % % reconstructed_x = x_points(idx_bone, :);
% % % reconstructed_y = target_points(idx_bone, :);
% % % mse_x(2) = l2loss(reconstructed_x, reconstructed_y);
% % % 
% % % % Cd31 -> idx 3
% % % idx_cd31 = 3:5:105;
% % % reconstructed_x = x_points(idx_cd31, :);
% % % reconstructed_y = target_points(idx_cd31, :);
% % % mse_x(3) = l2loss(reconstructed_x, reconstructed_y);
% % % 
% % % % yopro -> idx 4
% % % idx_yopro = 4:5:105;
% % % reconstructed_x = x_points(idx_yopro, :);
% % % reconstructed_y = target_points(idx_yopro, :);
% % % mse_x(4) = l2loss(reconstructed_x, reconstructed_y);
% % % 
% % % % peri -> idx 5
% % % idx_peri = 5:5:105;
% % % reconstructed_x = x_points(idx_peri, :);
% % % reconstructed_y = target_points(idx_peri, :);
% % % mse_x(5) = l2loss(reconstructed_x, reconstructed_y);
end