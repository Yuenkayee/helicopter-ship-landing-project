%% 这是将桨盘笛卡尔坐标系的坐标转换成甲板笛卡尔坐标系坐标的函数
%% 函数的输入包括：
%% 桨盘平面坐标系的无量纲坐标（x,y,z），采用 R 进行无量纲化
%% 桨盘平面到地面的无量纲高度 h ，采用 R 进行无量纲化
%% 甲板倾斜角度 delta，单位 rad
%% 直升机桨盘坐标 x 方向与甲板坐标 x 方向的夹角 Psi（在论文中一般认为是0），单位 rad
%% 桨盘的桨尖平面像对于水平面的倾斜角 alpha_TPP ，单位 rad，图示详见 Model_1999.P85
%% 尾流角 chi_e，单位 rad，图示详见 Model_1999.P85
%% 函数的输出包括：
%% 待转换的无量纲坐标 (x_hat,y_hat,z_hat)，采用 R 进行无量纲化

function [x_hat,y_hat,z_hat] = C2CH(x,y,z,delta,Psi,alpha_TPP,h,chi_e)
A = [cos(delta),0,-sin(delta);
    0,1,0;
    sin(delta),0,cos(delta)];
B = [cos(Psi),-sin(Psi),0;
    sin(Psi),cos(Psi),0;
    0,0,1];
C = [cos(alpha_TPP),0,-sin(alpha_TPP);
    0,1,0;
    sin(alpha_TPP),0,cos(alpha_TPP)];

Delta_z = h ./ (1 - tan(alpha_TPP + chi_e) .* tan(delta));
Delta_x = - Delta_z .* tan(alpha_TPP + chi_e);
hat_vec = A * B *(C*[x;y;z] - [Delta_x;0;Delta_z]);
[x_hat,y_hat,z_hat] = deal(hat_vec(1),hat_vec(2),hat_vec(3));
end