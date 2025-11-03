% MATLAB script to calculate the sum of a series and save it to a file with a random name

% Define the series (example: sum of 1/n^2 from n=1 to N)
N = 1000; % Number of terms
series_sum = 0;

for n = 1:N
    series_sum = series_sum + 1/(n^2);
end

% Generate a random filename
random_name = ['result_' num2str(randi(10000)) '.txt'];

% Save the result to the file
fid = fopen(random_name, 'w');
fprintf(fid, 'Sum of the series: %.10f\n', series_sum);
fprintf(fid, 'Number of terms: %d\n', N);
fclose(fid);

fprintf('Sum calculated: %.10f\n', series_sum);
fprintf('Result saved to: %s\n', random_name);