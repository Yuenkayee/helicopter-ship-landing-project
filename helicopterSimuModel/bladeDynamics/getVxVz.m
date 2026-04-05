%% 这是将直升机运动学状态量转换成桨盘系统所需要的输入状态量的函数 getVxVz
%% 函数的输出包括：
%% 1. 在无风假设下，通过体轴上的刚体速度分布计算自由来流对地的速度分布,考虑到来流的正方向问题，
%%    不难注意到，在参考文献里来流的正方向刚好和俄标下 x 与 y 的正方向相反，因此这里直接沿用计算得到的相关方向的值
%%    具体的方向说明详见 Model_2018_Hu 与笔记本上的图示
%% 函数的输入有：
%% 1. 速度矢量 vec_vel，包含俄标体轴下的各个方向，详见笔记本
%% 2. 角度矢量 vec_angle，具体的定义详见《直升机飞行动力学》


function [Vgx,Vgz] = getVxVz(vec_vel,vec_angle)
[var_theta, gamma, psi] = deal(vec_angle(1),vec_angle(2),vec_angle(3));
%% 下面的矩阵是地轴系到体轴系的坐标转换 (xT = TTD * xD 或者 xD = TTD' * xT)
T1 = [1,0,0;0,cos(gamma),sin(gamma);0,-sin(gamma),cos(gamma)];
T2 = [cos(var_theta),sin(var_theta),0;-sin(var_theta),cos(var_theta),0;0,0,1];
T3 = [cos(psi),0,- sin(psi);0,1,0;sin(psi),0,cos(psi)];
TTD = T1 * T2 * T3;
%% 将体轴上的速度分布转换到地面上并且按照参考文献的来流正方向计算自由来流的对地速度
vel_g = TTD' * vec_vel;
[Vgx,Vgz] = deal(vel_g(1),vel_g(2));
end