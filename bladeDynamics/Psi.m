%% 下面是计算第 q 片主桨转过角度的函数

function ps = Psi(q , psi)
N = 4;
ps = (q - 1) / N * (2 * pi ) + psi;
end