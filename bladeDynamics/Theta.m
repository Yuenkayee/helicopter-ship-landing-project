%% 下面是通过操纵总矩和周期变矩输入控制的第 q 支叶片上叶素的俯仰角
%% 函数的输入是: 
%% 无量纲径向坐标 r （通过 R 进行无量纲化）
%% 函数的输出是：
%% 输出是该径向坐标上的俯仰角 th

function th = Theta(psi, theta_0, theta_c, theta_s, r)
theta_twist = .05;   % 直升机翼剖面的线性扭转角
th = theta_0 + theta_c * cos(psi) + theta_s * sin(psi) + theta_twist * r;
end