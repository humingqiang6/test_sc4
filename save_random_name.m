% Generate a random filename
random_name = ['mean_func_' num2str(randi(9999)) '.m'];

% Read the content of the calculate_mean.m file
original_content = fileread('calculate_mean.m');

% Write the content to the new file with random name
fid = fopen(random_name, 'w');
fprintf(fid, '%s', original_content);
fclose(fid);

fprintf('Function saved to file: %s\n', random_name);