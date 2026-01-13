function output_string = cellToChar(missing_combination)
  % Initialize an empty string to store the output
  output_string = "";
  
  % Loop through each cell in the input cell array
  for i = 1:numel(missing_combination)
    % Combine elements within each cell using "_" as separator
    cell_content = strjoin(missing_combination{i}, '_');
    
    % Check for empty cell and handle accordingly
    if isequal(cell_content, "")
      cell_content = 'NoMiss';
    end
    
    % Append the combined string with separator
    if i > 1
      output_string = [output_string, '_and_'];
    end
    output_string = [char(output_string), char(cell_content)];
  end
end