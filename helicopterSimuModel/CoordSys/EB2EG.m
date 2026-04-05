%% 这是将桨盘椭圆坐标 EB 转换成地面椭圆坐标 EG 的函数

function [nu_hat,eta_hat,psi_hat] = EB2EG(nu,eta,psi,delta,Psi,alpha_TPP,h,chi_e)
[x,y,z] = E2C(nu,eta,psi);
[x_hat,y_hat,z_hat] = C2CH(x,y,z,delta,Psi,alpha_TPP,h,chi_e);
[nu_hat,eta_hat,psi_hat] = C2E(x_hat,y_hat,z_hat);
end