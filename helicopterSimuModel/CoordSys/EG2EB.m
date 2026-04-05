%% 这是将地面坐标 EG 转换成椭圆桨盘坐标 EB 的函数

function [nu,eta,psi] = EG2EB(nu_hat,eta_hat,psi_hat,delta,Psi,alpha_TPP,h,chi_e)
[x_hat,y_hat,z_hat] = E2C(nu_hat,eta_hat,psi_hat);
[x,y,z] = CH2C(x_hat,y_hat,z_hat,delta,Psi,alpha_TPP,h,chi_e);
[nu,eta,psi] = C2E(x,y,z);
end