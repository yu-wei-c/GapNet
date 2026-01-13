function normalized_X = get_normalization(X, cell_types)
R0 = 50;
R = 0:10:200;
R = kron(R, ones(1, length(cell_types)));
Factor = R0^3 ./ (R0 + R).^3;
X = X .* Factor';
normalized_X = log(X + 1);
end