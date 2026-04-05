%% 这是测试地效矩阵输出的代码
clear;
clc;
alpha_TPP = .3;
V_inf = .8;
h = 1.2;
m_max = 1;
n_num = 3;
delta = 0;
Psi = 0;

alpha_para_c = [.0199;.025;.0155;.033;.00802;.021];
lambda = getLambda(m_max,n_num,V_inf,alpha_TPP,alpha_para_c);
chi_e = getChi_e(V_inf,alpha_TPP,lambda);
disp(chi_e);
Acs = getAcc(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h);
disp('矩阵 Acc');
disp(Acs);
