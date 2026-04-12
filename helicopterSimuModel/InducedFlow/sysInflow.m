%% 这是alpha_para 所满足的状态空间方程

function [dalpha_para, chi] = sysInflow(t,inputs,states_inflow,alpha_para)
%% 首先需要引入 UH60 的相关参数
ft2m = 0.3048;              % 这是英尺到米的转换
R = 26.83;                  % 单位：ft         这是旋翼叶片的半斤
R = R * ft2m;
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度

%% 对重要的变量进行赋值和计算
m_max = 1;
n_num = 3;
V_inf = sqrt(states_inflow(10) * states_inflow(10) + states_inflow(11) * states_inflow(11)) / Omega / R;
alpha_TPP = states_inflow(1);
[alpha_para_c,alpha_para_s] = ...
    deal(alpha_para(1:(m_max + 1) * n_num) ,alpha_para((m_max + 1) * n_num + 1:(2 * m_max + 1) * n_num));
lambda = getLambda(m_max,n_num,V_inf,alpha_TPP,alpha_para_c);
alpha_e = getAlpha_e(V_inf,alpha_TPP,lambda);
chi = pi / 2 - alpha_e;

%% 计算相关矩阵
M_c = getM_c(m_max,n_num);
M_s = getM_s(m_max,n_num);
L_c = getL_c(m_max,n_num,alpha_e);
L_s = getL_s(m_max,n_num,alpha_e);
tau_c = getTau_c(m_max,n_num,t,inputs,states_inflow,alpha_para);
tau_s = getTau_s(m_max,n_num,t,inputs,states_inflow,alpha_para);
V = getV(V_inf,alpha_TPP,alpha_e,lambda);

dalpha_para_c = M_c \ ( - V * L_c \ alpha_para_c + 1 / 2 * tau_c);
dalpha_para_s = M_s \ ( - V * L_s \ alpha_para_s + 1 / 2 * tau_s);
dalpha_para_ = Omega .* [dalpha_para_c;dalpha_para_s];
dalpha_para = zeros(9,1);
for i = 1:9
    dalpha_para(i) = dalpha_para_(i);
end
end