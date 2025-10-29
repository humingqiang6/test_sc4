function result = calculate_mean(data)
% CALCULATE_MEAN computes the mean value of the input data
% Input: data - a vector or matrix of numeric values
% Output: result - the mean value of the input data

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = mean(data(:));  % Calculate mean of all elements in the input
end