function idx_missing = get_idx_for_specified_missing_channel(mask, missing_channel)
    
    switch missing_channel
        case 'cxcl'
            idx = 1:5:105;
        case 'bone'
            idx = 2:5:105;
        case 'cd31'
            idx = 3:5:105;
        case 'yopro'
            idx = 4:5:105;
        case 'peri'
            idx = 5:5:105;
        otherwise
            idx = [];
    end
    idx_missing = zeros([1, size(mask, 2)]);
    for i = 1:size(mask, 2)
        mask_cell = mask(idx, i);
        if any(mask_cell) > 0
            idx_missing(i) = 0;
        else
            idx_missing(i) = 1;
        end
    end
    idx_missing = logical(idx_missing);
end