%% 这是对复合函数进行偏导计算的算子，进入算子函数模型是 f(epsilon,nu,psi)
%% 算子返回的是该函数在 epsilon0,nu0,psi0 处 z 上的偏导数
%% 在变量 z 上求偏导数，复合关系是直角坐标到椭圆坐标的转换

function partial_f = partialOnz(f,epsilon0,nu0,psi0,chi_e)
%% 下面计算 eta0
eta0 = epsilon0 * cos(chi_e) / nu0;
[x0,y0,z0] = E2C(nu0,eta0,psi0);
% 下面的最小微分步长，待调整
delta_z = 1e-10;
delta_epsilon = 1e-10;
delta_nu = 1e-10;
[nu1,~,~] = C2E(x0,y0,z0 + delta_z);
partialEpsilonOnz = - 1 / cos(chi_e);
partialNuOnz = (nu1 - nu0) / delta_z;
partialFOnEpsilon = (f(epsilon0 + delta_epsilon, nu0, psi0) - f(epsilon0, nu0, psi0)) / delta_epsilon;
partialFOnNu = (f(epsilon0, nu0 + delta_nu, psi0) - f(epsilon0, nu0, psi0)) / delta_nu;
partial_f = partialFOnEpsilon * partialEpsilonOnz + partialFOnNu * partialNuOnz;
end