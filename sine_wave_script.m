% MATLAB script to plot a sine wave
% Clear workspace and command window
clear;
clc;

% Define x values from 0 to 4π with small increments
x = 0:0.01:4*pi;

% Calculate corresponding y values (sine of x)
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Add labels for important points
hold on;
plot([0, 2*pi, 4*pi], [0, 0, 0], 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
legend('sin(x)', 'Zero crossings', 'Location', 'best');
hold off;