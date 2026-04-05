%% 该函数是计算 H_n^m 的函数，输入依次是 m, n
%% 经检查符合计算模型（Model_1989,P177），20250616
function h = H(m,n)
h = dfactorial(n + m - 1) * dfactorial(n - m - 1) / dfactorial(n + m) / dfactorial(n - m);
end
