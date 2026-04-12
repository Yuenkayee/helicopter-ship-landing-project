%% 这是进行接口转换的函数，服务对象时 fuselage.m 和 horizontalTail.m
%% 函数的输入是 syshelicopter.m 中的各个状态量和中间变量，输出是进入平尾和机身气动模型的量
%% 为了简化起见，该函数拟在 syshelicopter.m 中调用一次，计算结果直接进入 fuselage 和 horizontalTail
function [ROTOR_para, GUST_para, MOTION_para] = interfaceTrans(thrust, chi, beta_1c, vec_vel, vec_omega)
lbf2New = 4.45;             % 磅力到牛顿的换算
new2LB = 1 / lbf2New;       % 牛顿到磅力的换算
ft2m = 0.3048;              % 这是英尺到米的转换（可以用做速度转换）
m2ft = 1 / ft2m;            % 这是米到英尺的转换（可以用做速度转换）
rho = 2.3769e-03;           % 空气密度 单位 slug/ft^3
rad2Deg = 180 / pi;         % 弧度到度的转换
THA = thrust * new2LB;      % 将动力从牛顿力转换成磅力

VXB = vec_vel(1) * m2ft;    % 将速度矢量在体轴上的坐标从俄标 m/s 转换成美标 ft/s
VYB = vec_vel(3) * m2ft;    % 将速度矢量在体轴上的坐标从俄标 m/s 转换成美标 ft/s
VZB = - vec_vel(2) * m2ft;  % 将速度矢量在体轴上的坐标从俄标 m/s 转换成美标 ft/s

CHIPMR = chi * rad2Deg;        % 将 wake skew angle 的量纲从 RAD 转换成 DEG
AIFMR = beta_1c * rad2Deg;     % 将纵向谐波挥舞振幅从 RAD 转换成 DEG
KCT = 1.0;
% TDWO = 0.01038;           % 计算下洗延迟时需要的因子，这里假设无延迟

XH = 1.3056;
YH = 0;
ZH = -5.9331;

p = vec_omega(1);
q = vec_omega(3);
r = - vec_omega(2);

OMGTMR = 27.0;
RMR = 26.83;

LTHETA = - 3.0 * pi / 180.0;
ct = cos(LTHETA);
st = sin(LTHETA);
cp = 1.0;
sp = 0.0;

MUXYZHMR = [VXB + q * ZH - r * YH; VYB + r * XH - p * ZH; VZB - q * XH + p * YH] ./ OMGTMR ./ RMR;
MUXYZSMR = [ct, 0, -st; st * sp, cp, ct * sp; st * cp, -sp, ct * cp] * MUXYZHMR;

[MUXSMR, MUYSMR, ~] = deal(MUXYZSMR(1), MUXYZSMR(2), MUXYZSMR(3));

MUTOTMR = sqrt(MUXSMR * MUXSMR + MUYSMR * MUYSMR);
CTA = THA / rho / pi / OMGTMR / OMGTMR / RMR / RMR / RMR / RMR;
DWSHMR = KCT * CTA / 2 / MUTOTMR;

ROTOR_para = [DWSHMR; CHIPMR; AIFMR];
GUST_para = [0;0;0];
MOTION_para = [VXB;VYB;VZB];

end