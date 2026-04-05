%% 这是计算等效速度的函数
%% 函数的输入为：
%% 无量纲自由来流速度 V_inf （采用 Omega * R 进行无量纲化）
%% 桨尖平面倾斜角 alpha_TPP，单位 rad
%% 尾流倾斜角 alpha_e（通过 getAlpha_e 函数计算得到）单位 rad
%% 入流系数 lambda（通过 getLambda 函数计算得到）
%% 函数的输出为：
%% 无量纲等效速度 V （采用 Omega * R 进行无量纲化）

function V = getV(V_inf,alpha_TPP,alpha_e,lambda)
mu = V_inf * cos(alpha_TPP);
lambda_f = V_inf * sin(alpha_e);
lambda_m = - lambda_f + lambda;
V = (mu ^2 +(lambda + lambda_m) * lambda) / sqrt(mu^2 + lambda^2);
end