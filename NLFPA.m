% def range of n values + trials
nval = [100, 200, 500, 1000, 2000, 5000, 10000];
numTrials = 501; 

% init arr to store the avg comp times
avgTimeInv = zeros(length(nval), 1);
avgTimeChol = zeros(length(nval), 1);

for a = 1:length(nval)
    n = nval(a);

    invTime = zeros(numTrials, 1);
    cholTime = zeros(numTrials, 1);
    
    for b = 1:numTrials

        % gen rand perturbations for diagonal + off-diagonal indicies
        random_diag = 4 + rand(n, 1); random_offdiag = 0.5 * rand(n-1, 1);
        
        % constr tridiagonal + sparse matrix 
        A_n = sparse(diag(random_offdiag, 1) + diag(random_offdiag, -1) + diag(random_diag));
        b_n = rand(n, 1);
        
        % time for inv matrix
        tic;
        A_inv = inv(A_n);
        x_inv = A_inv * b_n;
        invTime(b) = toc;
        
        % time for chol matrix
        R = chol(A_n, 'lower');
        tic;
        x_chol = R' \ (R \ b_n);
        cholTime(b) = toc;
    end
    
    % comp avg times for curr n
    avgTimeInv(a) = mean(invTime);
    avgTimeChol(a) = mean(cholTime);
end

% fit polys to time 
invPoly = polyfit(log(nval), log(avgTimeInv), 1);
cholPoly = polyfit(log(nval), log(avgTimeChol), 1);

% graph for matrix inversion
figure;
loglog(nval, avgTimeInv, '-o', 'LineWidth', 2);
xlabel('Matrix size n');
ylabel('Average computing time (seconds)');
title('Average Computing Time vs Matrix Size (Matrix Inversion)');
legend('Measured Time', 'Location', 'NorthWest');
grid on;

% graph for Cholesky factorization
figure;
loglog(nval, avgTimeChol, '-o', 'LineWidth', 2);
xlabel('Matrix size n');
ylabel('Average computing time (seconds)');
title('Average Computing Time vs Matrix Size (Cholesky Factorization)');
legend('Measured Time', 'Location', 'NorthWest');
grid on;

% % % use this to find big O
% % disp('Fitted polynomial coefficients for matrix inversion:');
%  disp(p_inv);
% % disp('Fitted polynomial coefficients for Cholesky factorization:');
%  disp(p_chol);
% 
% % calc bigO and display result
% big_o_inv = p_inv(1);
%  big_o_chol = p_chol(1);
%  fprintf('matrix inversion: O(n^%.2f)\n', big_o_inv);
%  fprintf('cholesky factorization: O(n^%.2f)\n', big_o_chol);