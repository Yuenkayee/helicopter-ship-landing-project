%% 这是测试 partial On z 的函数
clear;
clc;
alpha_TPP = .05;
V_inf = .6;
h = 0.8;
m_max = 1;
n_num = 3;
delta = 0;
Psi = 0;
alpha_para_c = [.0199;.025;.0155;.033;.0802;.021];
lambda = getLambda(m_max,n_num,V_inf,alpha_TPP,alpha_para_c);
chi_e = getChi_e(V_inf,alpha_TPP,lambda);
disp(chi_e);
%% 下面是用于测试的值
 r = 0; j = 1; l = 1; k = 3;
% epsilon = 10;
% nu = .5;
% psi = .4;
% 
% 
% eta = epsilon  .* cos(chi_e)  ./ nu; % 这里 nu 和 chi_e 的转化关系公式待检查 20250603
% [nu_hat,eta_hat,psi_hat] = EB2EG(nu,eta,psi,delta,Psi,alpha_TPP,h,chi_e);
% disp([nu_hat,eta_hat,psi_hat]);

% disp(' getAcc(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h) 的值如下');
% disp( getAcc(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h));

disp('F1(j,l,k,delta,Psi,alpha_TPP,h,chi_e) 的值如下');
disp(F1(j,l,k,delta,Psi,alpha_TPP,h,chi_e));
% 
function integratResult = F1(j,l,k,delta,Psi,alpha_TPP,h,chi_e)
f1 = @(epsilon,nu,psi) f(0,j,l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = 1 ./ 2 ./ pi .* integral3(f1,0,1e1,1e-2,1,0,2 .* pi,'Method','iterated','RelTol',1e-2,'AbsTol',1e-2);
end

function integratResult = F2(r,j,l,k,delta,Psi,alpha_TPP,h,chi_e)
f2 = @(epsilon,nu,psi) f(r,j,l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = 1 ./ pi .* integral3(f2,0,1e3,1e-2,1,0,2 .* pi,'Method','iterated','RelTol',1e-5,'AbsTol',1e-5);
end

function fToBePartial = f(r,j,l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
eta = epsilon  .* cos(chi_e)  ./ nu; % 这里 nu 和 chi_e 的转化关系公式待检查 20250603
[nu_hat,eta_hat,psi_hat] = EB2EG(nu,eta,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBePartial = nP(r,j,nu)  .* cos(r  .* psi)  .* ...
               coreFunction_c(l,k,nu_hat,eta_hat,psi_hat,alpha_TPP,delta,Psi);
end