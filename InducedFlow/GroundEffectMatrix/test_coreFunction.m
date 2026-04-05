%% 这是测试 coreFunction 的代码
clear;
clc;
alpha_TPP = .1;
V_inf = .8;
h = 1.2;
m_max = 1;
n_num = 3;
delta = 0;
Psi = 0;
alpha_para_c = [.0199;.025;.0155;.033;.00802;.021];
lambda = getLambda(m_max,n_num,V_inf,alpha_TPP,alpha_para_c);
chi_e = getChi_e(V_inf,alpha_TPP,lambda);

l = 1;
k = 2;
nu = .5;
eta = .6;
psi = .8;
[nu_hat,eta_hat,psi_hat] = EB2EG(nu,eta,psi,delta,Psi,alpha_TPP,h,chi_e);

val = coreFunction_s(l,k,nu_hat,eta_hat,psi_hat,alpha_TPP,delta,Psi);
disp(val);