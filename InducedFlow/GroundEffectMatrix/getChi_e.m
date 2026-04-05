%% 这是计算 chi_e 的函数，chi_e 的具体定义详见 Model_1999
%% 输入有：
%% 速度 V_inf 是无量纲自由来流速度，通过 Omega * R 进行无量纲化

function chi_e = getChi_e(V_inf,alpha_TPP,lambda)
%% 下面计算 lambda 和 mu
mu = V_inf * cos(alpha_TPP);

%% 下面计算 chi 和 chi_e
chi = atan(lambda / mu);
chi_e = atan(pi^2 / 4 * tan(chi));

end