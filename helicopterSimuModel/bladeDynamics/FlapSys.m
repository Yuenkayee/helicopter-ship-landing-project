%% 这是主桨的动力学系统，主要描述挥舞现象的建模
%% 升力的计算主要依靠叶素理论
%% 主桨包含的参数有：主桨叶片长度，平均气动弦长，叶片扭转角，初始安装角，叶片升力系数，垂直铰的扭簧弹性系数
%% q 表示第 q 枚桨叶，t 表示仿真时间
%% 函数的输入有：
%% 有量纲的时间 t;
%% 有量纲的输入 inputs，包含总距 theta_0，周期变距 theta_s 与 theta_c;
%% 有量纲的状态量 states, 依次包含：
%% 桨盘倾斜角 alpha_TPP; 
%% 桨轴平面与地面的夹脚 alpha_s;
%% 四枚桨叶各自的挥舞角与挥舞角速度 beta, dbeta; 
%% 欧美坐标系下的自由来流速度 Vx, Vz; （这与飞行器的地速刚好相反）
%% 20250908: 根据最新的模型模型和相关角度的定义和计算，重新对桨盘模型进行更正，states 内增加了桨轴平面和地面的夹脚 alpha_s

function [dbetas,ddbetas] = FlapSys(t,inputs,states_flap,alpha_para)
%% 首先引入重要的参数
ft2m = 0.3048;              % 这是英尺到米的转换
slug2kg = 14.5939;          % 这是 slug 到 kg 的转换
Ib = 1512.6;                % 单位：slug.ft^2  这是旋翼相对于铰链的转动惯量
Ib = Ib * slug2kg * ft2m^2; % 国际单位换算
Mb = 86.7;                  % 单位：slug.ft    这是旋翼相对于铰链的静矩
Mb = Mb * slug2kg * ft2m;
e  = 5.08;                  % 单位：ft         这是旋翼根部开始的位置
e  = e * ft2m;
R = 26.83;                  % 单位：ft         这是旋翼叶片的半斤
R = R * ft2m;
g = 9.81;                   % 单位：m / s^2    这是重力加速度
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度

%% 对模型需要的状态量和参数进行赋值
m_max = 1;
n_num = 3;
[theta_0,theta_s,theta_c] = ...
    deal(inputs(1),inputs(2),inputs(3));
[alpha_s, betas, dbetas, Vgx, Vgz] = ...
    deal(states_flap(1), states_flap(2:5), states_flap(6:9),states_flap(10), states_flap(11));
[alpha_para_c,alpha_para_s] = ...
    deal(alpha_para(1:(m_max + 1) * n_num) ,alpha_para((m_max + 1) * n_num + 1:(2 * m_max + 1) * n_num));

%% 下面计算 ddbeta
psi_0 = t * Omega;
ddbetas = (1:4)';
    for q = 1:4
        psi = Psi(q , psi_0);
        vel_vz = @(radius) Omega * R * vz(radius / R, psi, m_max, n_num, alpha_para_c, alpha_para_s);
        theta = @(radius) Theta(psi, theta_0, theta_c, theta_s, radius / R);
        Lqrr = @(radius) radius * Lq(radius, theta(radius), alpha_s, Vgx, Vgz, vel_vz(radius), betas(q), dbetas(q), psi);
        ddbetas(q) = 1 / Ib * (integral(Lqrr,0,R,'ArrayValued',true) - Mb * g - (Ib + e * Mb) * Omega * Omega * betas(q));
    end
end