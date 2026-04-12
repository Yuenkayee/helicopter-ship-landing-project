%% 这是直升机的动力学模型
%% 模型的输入包括：
%% 1. 带量纲的时间 t （单位：秒）
%% 2. 系统所有的状态量 states（一共 29 个状态量, 并且是列向量）, 包括：
%%    体轴坐标系的速度矢量坐标 Vx, Vy, Vz (单位 m/s)，或者统一称为 vec_vel
%%    直升机的姿态角 var_theta, gamma, psi（单位 rad），或者统一称为 vec_angle
%%    体轴坐标系下的角速度矢量坐标 omega_x,omega_y,omega_z（单位 rad/s），或者统一称为 vec_omega
%%    地面坐标系下的位移矢量坐标 x,y,z （单位 m）
%%    四枚桨叶各自的挥舞角度和挥舞角速度 betas（单位 rad/s）, dbetas （单位 rad/s）
%%    诱导速度分布模型的傅立叶参数（共9个） alphas (单位 1)
%% 3. 经过傅立叶变换得到的桨尖平面的锥度角，后倒角和侧倾角 beta_0,beta_1c,beta_1s （单位 rad）
%% 20260406: 需要注意的是，所有的状态量都是列向量，这一点在该代码中已经得到了修正，目前至少可以验证对 Thurst, sysInflow, FlapSys 是统一的
%% 模型的输出包括：
%% 1. 所有状态量 states 关于时间的导数 dstates

function dstates = sysHelicopter(t,inputs,states,beta_0cs)
%% 为各个输入矢量赋值
beta_1c = beta_0cs(2);
beta_1s = beta_0cs(3);
betas = states(13:16);
dbetas = states(17:20);
alpha_para = states(21:29);
vec_vel = states(1:3);
vec_angle = states(4:6);
vec_omega = states(7:9);

%% 根据已有的状态量计算 alpha_TPP , alpha_s 以及自由来流的地速 Vgx, Vgz
alpha_TPP = getAlpha_TPP(vec_vel,beta_1c,beta_1s);
alpha_s = getAlpha_s(vec_angle);
[Vgx,Vgz] = getVxVz(vec_vel,vec_angle);

%% 计算系统的推力
states_thrust = [alpha_s;betas;dbetas;Vgx;Vgz];
thrust = Thurst(t,inputs,states_thrust,alpha_para);

%% 有限维入流系统，主要描述桨盘诱导速度分布
%% 入流系统包含了 alpha_para 的九个状态量
states_inflow = [alpha_TPP;betas;dbetas;Vgx;Vgz];
[dalpha_para, chi] = sysInflow(t,inputs,states_inflow,alpha_para);

%% 气动模型
[ROTOR_para, GUST_para, MOTION_para] = interfaceTrans(thrust, chi, beta_1c, vec_vel, vec_omega);
[Fmf, ALFWF] = fuselage(ROTOR_para, GUST_para, MOTION_para);
Mmh = horizontalTail(ROTOR_para, ALFWF, GUST_para, MOTION_para);

%% 刚体动力学系统，主要描述直升机的刚体运动
%% 刚体动力学的状态量 x 包含了 Vx,Vy,Vz,var_theta, gamma, psi,omega_x,omega_y,omega_z,x,y,z
%% 共十二个状态量
x = states(1:12);
[Fmt,Mmt] = MomentAndForce(beta_1s,beta_1c,thrust);
Fm = Fmt + Fmf;
Mm = Mmt + Mmh;
inputs_fm = [Fm;Mm];
dx = RigidBodyDynamics(x,inputs_fm);

%% 桨叶挥舞动力学系统，主要描述各桨叶的挥舞运动
%% 桨叶挥舞系统的状态量[betas,dbetas]一共包含了8个状态量
states_flap = [alpha_s; betas; dbetas; Vgx; Vgz];
[dbetas,ddbetas] = FlapSys(t,inputs,states_flap,alpha_para);

%% 所有的状态量如下所示
dstates = [dx;dbetas;ddbetas;dalpha_para];
end