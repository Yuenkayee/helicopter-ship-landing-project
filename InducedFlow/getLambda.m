%% 这是计算入流系数 lambda 的函数
%% 输入有：
%% 速度 V_inf 是无量纲自由来流速度，通过 Omega * R 进行无量纲化
%% 桨尖平面倾斜角 alpha_TPP, 单位 rad
%% 诱导速度分布参数矢量 alpha_para_c
%% 请注意添加悬停时的特殊情景

function lambda = getLambda(m_max,n_num,V_inf,alpha_TPP,alpha_para_c)
lambda_f = V_inf * sin(alpha_TPP);
mu = V_inf * cos(alpha_TPP);
alpha_e = alpha_TPP;
iterNum = 20;
for iter = 1:iterNum
    L_c = getL_c(m_max,n_num,alpha_e);
    vec = L_c \ alpha_para_c;
    lambda_m  = 2 / sqrt(3) * vec(1);
    lambda = lambda_f + lambda_m;
    alpha_e = atan(lambda / mu);
end

end