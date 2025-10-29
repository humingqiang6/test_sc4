% MATLAB script to save the mean calculation function with a random filename
% Generate a random name for the function file
random_name = ['func_' num2str(randi(999999)) '.m'];

% Read the content of the original function
original_content = fileread('calculate_mean.m');

% Write the content to the new file with random name
fid = fopen(random_name, 'w');
fprintf(fid, '%s', original_content);
fclose(fid);

fprintf('Function saved to file: %s\n', random_name);