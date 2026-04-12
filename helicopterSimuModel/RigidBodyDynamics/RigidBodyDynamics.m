%% 这是所有刚体运动的运动学和动力学方程模块，想这个模块输入的主要内容是刚体受到的力和力矩
%% 所有参数的单位都是国际单位制,具体的原始数据参见 multiCal.m
%% 直升机的动力学方程的坐标系均采用俄标，转动惯量的数据也采用俄标
%% 直升机具体的参数详见 Model_1984_NASA
%% 所有传入的参数均是列向量

function dx = RigidBodyDynamics(x,inputs_fm)
%% 下面是一些基本参数
g = 9.81;           % 重力加速度，单位 m/s^2
m = 7.5473e+03;     % 直升机质量，单位 kg
Ixx = 7.7158e+03;   % 直升机转动惯量，单位 kg·m^2
Iyy = 4.8910e+04;   % 直升机转动惯量，单位 kg·m^2
Izz = 5.2646e+04;   % 直升机转动惯量，单位 kg·m^2
Ixy = 2.0648e+03;   % 直升机转动惯量，单位 kg·m^2

%% 下面对状态量赋值
[vec_v,var_theta,gamma,psi,omega_x,omega_y,omega_z,vec_omega] = ...
    deal(x(1:3),x(4),x(5),x(6),x(7),x(8),x(9),x(7:9));
[Fm,Mm] = deal(inputs_fm(1:3),inputs_fm(4:6));

%% 下面是平动动力学方程
dv = 1 / m.* Fm - ...
     g.*[sin(var_theta); cos(var_theta) * cos(gamma); - cos(var_theta) * sin(gamma)] + ...
     cross(vec_v,vec_omega);

%% 下面是转动动力学方程
I = [Ixx,-Ixy,0; Ixy,Iyy,0; 0,0,Izz];
vec_moment = [omega_y * omega_z * (Izz - Iyy) + omega_x * omega_z * Ixy;
              omega_x * omega_z * (Ixx - Izz) + omega_y * omega_z * Ixy;
              omega_x * omega_y * (Iyy - Ixx) + (omega_y * omega_y - omega_x * omega_x) * Ixy];
domega = I \ (Mm - vec_moment);

%% 下面是转动运动学方程
dvar_theta = omega_z * cos(gamma) + omega_y * sin(gamma);
dgamma = omega_x - tan(var_theta) * (omega_y * cos(gamma) - omega_z * sin(gamma));
dpsi = (omega_y * cos(gamma) - omega_z * sin(gamma)) / cos(var_theta);

%% 下面将速度从体轴坐标系投影到地面坐标系，以获得飞行器在地面各个方向上的速度(平动运动学方程)
%% 下面的矩阵是地轴系到体轴系的坐标转换 (xT = TTD * xD 或者 xD = TTD' * xT)
T1 = [cos(psi),0,-sin(psi);
      0,1,0;
      sin(psi),0,cos(psi)];
T2 = [cos(var_theta), sin(var_theta), 0;
      -sin(var_theta), cos(var_theta),0;
      0,0,1];
T3 = [1,0,0;
    0,cos(gamma),sin(gamma);
    0,-sin(gamma),cos(gamma)];
TTD = T3 * T2 * T1;
dxyz_g = TTD' * vec_v;

dx = [dv;dvar_theta;dgamma;dpsi;domega;dxyz_g];
end