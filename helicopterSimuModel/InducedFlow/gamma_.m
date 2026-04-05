%% 这是为 L_c ，L_s 的计算提供参数 Gamma_j_n^r^m 的函数
%% 经初步检查符合基本元素计算符合模型（Model_1989,P178），20250616
function Gamma = gamma_(m,n,r,j)
if mod(r + m, 2) == 0
    Gamma = (-1)^((n + j - 2 * r)/ 2) / sqrt(H(m,n) * H(r,j)) ...
            * (2 * sqrt((2 * n + 1) * (2 * j + 1)))...
            / (j + n) / (j + n + 2) / ((j - n)^2 - 1);
elseif j == n + 1 || j == n - 1
    Gamma = pi * sign(r - m) / 2 / sqrt(H(m,n) * H(r,j))...
            / sqrt((2 * n + 1) * (2 * j + 1));
else
    Gamma = 0;
end