%% 下面计算椭圆坐标系下地面速度的函数
%% 需要注意的是，尾流地面椭圆坐标系的中心和着陆船体目标点的中心并不一定在同一点
%% 地面椭圆坐标系的中心受桨盘平面的倾斜角度 alpha_TTP 和入流比，前进比的影响 
%% 函数的输入是以尾流地面椭圆坐标系的中心来计算的

function g_vel = getgVel(nu_hat,eta_hat,psi_hat,g_0,g_c,g_s)
g_vel = g_0 + g_c * radius(nu_hat,eta_hat) * cos(psi_hat) + g_s * radius(nu_hat,eta_hat) * sin(psi_hat);
end

%% r 关于 nu 和 eta 的表达式需要检查 20250604
function r = radius(nu,eta)
r = sqrt(1 + eta * eta - nu * nu);
end