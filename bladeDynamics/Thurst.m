%% 这是计算桨盘动力系统推力的函数
%% 函数的输入有：
%% 有量纲的时间 t 
%% 有量纲的状态量 states, 依次包含：
%% 桨盘倾斜角 alpha_TPP; 
%% 桨轴平面与地面的夹脚 alpha_s;
%% 四枚桨叶各自的挥舞角与挥舞角速度 beta, dbeta; 
%% 欧美坐标系下的自由来流速度 Vx, Vz; （这与飞行器的地速刚好相反）
%% 20250908: 根据最新的模型模型和相关角度的定义和计算，重新对桨盘模型进行更正，states 内增加了桨轴平面和地面的夹脚 alpha_s


function T = Thurst(t,inputs,states_thrust,alpha_para)
%% 首先确定关键参数
ft2m = 0.3048;              % 这是英尺到米的转换
R = 26.83;                  % 单位：ft         这是旋翼叶片的半径
R = R * ft2m;
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度

%% 需要对各个参数进行赋值
m_max = 1;
n_num = 3;
[theta_0,theta_s,theta_c] = ...
    deal(inputs(1),inputs(2),inputs(3));
[alpha_s, betas, dbetas, Vgx, Vgz] = ...
    deal(states_thrust(1), states_thrust(2:5), states_thrust(6:9),states_thrust(10), states_thrust(11));
[alpha_para_c,alpha_para_s] = ...
    deal(alpha_para(1:(m_max + 1) * n_num) ,alpha_para((m_max + 1) * n_num + 1:(2 * m_max + 1) * n_num));

%% 下面计算桨盘升力
psi_0 = t * Omega;
T = 0;
    for q = 1:4
        psi = Psi(q , psi_0);
        vel_vz = @(radius) Omega * R * vz(radius / R, psi, m_max, n_num, alpha_para_c, alpha_para_s);
        theta = @(radius) Theta(psi, theta_0, theta_c, theta_s, radius / R);
        Lqr = @(radius) Lq(radius, theta(radius), alpha_s, Vgx, Vgz, vel_vz(radius), betas(q), dbetas(q), psi);
        T = T + integral(Lqr,0,R,'ArrayValued',true);
    end
end