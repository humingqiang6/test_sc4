function [x, info] = solve_linear_equations(A, b)
% SOLVE_LINEAR_EQUATIONS Solves linear system of equations Ax = b
% Input:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1) 
% Output:
%   x - solution vector
%   info - structure with solution information
%
% This function solves a system of linear equations using multiple methods
% depending on the properties of the coefficient matrix.

    % Initialize info structure
    info = struct();
    info.method_used = '';
    info.condition_number = cond(A);
    
    % Check if the matrix is square
    [rows, cols] = size(A);
    if rows ~= cols
        error('Coefficient matrix A must be square');
    end
    
    % Check dimensions compatibility
    if length(b) ~= rows
        error('Dimensions of A and b are incompatible');
    end
    
    % Determine the best method based on matrix properties
    if issymmetric(A) && chol(A) % Check if matrix is symmetric positive definite
        x = A \ b;  % MATLAB will automatically use Cholesky decomposition
        info.method_used = 'Cholesky';
    elseif rcond(A) < 1e-12  % Check if matrix is ill-conditioned
        warning('Matrix is ill-conditioned; using pseudoinverse');
        x = pinv(A) * b;
        info.method_used = 'Pseudoinverse';
    else
        % Use standard Gaussian elimination
        x = A \ b;
        info.method_used = 'Gaussian Elimination';
    end
    
    % Calculate residual
    info.residual = norm(A*x - b);
end