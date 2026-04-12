%% 这是计算 alpha_s 的函数，alpha_s 是计算叶素升力的重要参数
%% alpha_s 的物理意义是桨毂平面（S-S 平面）与地面的夹角，nose down 方向为正
%% 函数的输入包括：
%% 1. 有量纲的直升机质点速度在体轴坐标系中的矢量 vec_angle，单位 rad
%% 函数的输出为：
%% 1. 有量纲的角度 alpha_s，单位 rad

function alpha_s = getAlpha_s(vec_angle)
[var_theta,gamma,psi] = deal(vec_angle(1),vec_angle(2),vec_angle(3));
%% 首先计算桨轴方向在地面坐标系下的坐标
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
%% 下面的矩阵是桨轴系到体轴系的坐标转换
delta = 3 * pi / 180;
TTS = [cos(delta), sin(delta), 0;
       - sin(delta), cos(delta), 0;
       0,0,1];
%% 下面是桨轴系到地轴系的坐标转换
TDS = TTD' * TTS;
%% 下面是桨轴系轴桨毂平面的法线矢量在地面上的坐标
vec_disk = TDS * [0;1;0];
vec_ground = [0;1;0];
alpha_s = acos(vec_disk' * vec_ground);
end