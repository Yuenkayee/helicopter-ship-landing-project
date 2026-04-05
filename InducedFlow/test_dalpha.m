%% 这是测试计算 lambda 的函数
clear;
clc;
t = 1.23;
ft2m = 0.3048;              % 这是英尺到米的转换
R = 26.83;                  % 单位：ft         这是旋翼叶片的半斤
R = R * ft2m;
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度
m_max = 1;
n_num = 2;
V_inf = 0.8;
alpha_TPP = 0.12;
states = [alpha_TPP,0,0, V_inf * R * Omega,0];
inputs = [.13,-.1,.2];
% alpha_para_c = [.199;.25;.55;.33;.402;.021;.418;.805;.713];
% alpha_para_s = [.201;.20;.081;.165;.012;.23];
alpha_para_c = [.199;.25;.55;.33];
alpha_para_s = [.201;.20];
alpha_para = [alpha_para_c;alpha_para_s];

lambda = getLambda(m_max,n_num,V_inf,alpha_TPP,alpha_para_c);
alpha_e = getAlpha_e(V_inf,alpha_TPP,lambda);

%% 计算相关矩阵
M_c = getM_c(m_max,n_num);
M_s = getM_s(m_max,n_num);
L_c = getL_c(m_max,n_num,alpha_e);
L_s = getL_s(m_max,n_num,alpha_e);
tau_c = getTau_c(m_max,n_num,t,inputs,states,alpha_para);
tau_s = getTau_s(m_max,n_num,t,inputs,states,alpha_para);
V = getV(V_inf,alpha_TPP,alpha_e,lambda);
disp(inv(M_s));
%% 计算 dalpha
dalpha_para_c = M_c \ ( - V * L_c \ alpha_para_c + 1 / 2 * tau_c);
dalpha_para_s = M_s \ ( - V * L_s \ alpha_para_s + 1 / 2 * tau_s);
dalpha_para = [dalpha_para_c;dalpha_para_s];
disp(dalpha_para);