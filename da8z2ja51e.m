function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   info - 求解信息结构体，包含解的状态信息

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数：系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 初始化信息结构体
    info = struct();
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵的条件数
        cond_num = cond(A);
        info.condition_number = cond_num;
        
        if cond_num > 1e12
            warning('矩阵条件数很大，可能导致数值不稳定');
            info.warning = '矩阵可能病态';
        end
        
        % 尝试求解方程组
        try
            x = A \ b;  % 使用MATLAB的左除运算符求解
            info.status = '唯一解';
            info.rank = rank(A);
        catch ME
            error(['求解过程中发生错误: ', ME.message]);
        end
    else
        % 对于非方阵，求最小二乘解
        info.is_rectangular = true;
        info.rank = rank(A);
        
        if info.rank == min(m, n)
            % 满秩情况
            if m > n
                % 超定系统（方程多于未知数），求最小二乘解
                x = A \ b;
                info.status = '最小二乘解';
            else
                % 欠定系统（未知数多于方程），求最小范数解
                x = A \ b;
                info.status = '最小范数解';
            end
        else
            % 秩亏情况
            x = pinv(A) * b;  % 使用伪逆求解
            info.status = '伪逆解（秩亏矩阵）';
        end
    end
    
    % 验证解的准确性
    residual = A * x - b;
    info.residual_norm = norm(residual);
    
    % 如果是唯一解，检查是否满足方程
    if strcmp(info.status, '唯一解')
        if info.residual_norm < 1e-10
            info.solution_verified = true;
        else
            info.solution_verified = false;
            warning('解可能不准确，残差范数为 %f', info.residual_norm);
        end
    end
end