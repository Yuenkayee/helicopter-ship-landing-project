%% 这是测试诱导速度分布模型的函数
clear;
clc;
t = .11;
ft2m = 0.3048;              % 这是英尺到米的转换
R = 26.83;                  % 单位：ft         这是旋翼叶片的半斤
R = R * ft2m;
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度
m_max = 2;
n_num = 4;
V_inf = 0.8;
alpha_TPP = 0.12;
states = [alpha_TPP,0,0, V_inf * R * Omega,0];
inputs = [.03,-.01,.02];
alpha_para_c = [.199;.25;.55;.733;.402;.021;.418;.805;.713;.122;.301;.511];
alpha_para_s = [.201;.20;.081;.165;.012;.23;.201;.776];

radius = linspace(0,1,100);
psi = linspace(0,2*pi,100);
[radius,psi] = meshgrid(radius,psi);
