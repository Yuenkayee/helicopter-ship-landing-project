%% 这是计算 M_c 的矩阵,输入参数包括最大的上标 m_max 和下表数目 n_num 

function M = getM_c(m_max,n_num)
M = [];
for m = 0:m_max
    for count_n = 1:n_num
       n = m + count_n * 2 - 1;
       M = [M, 2 / pi * H(m,n)];
    end
end
M = diag(M);