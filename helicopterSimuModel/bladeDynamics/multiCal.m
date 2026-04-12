%% 下面是桨盘中心在体轴坐标系中的坐标(xh,yh,zh)的计算,计算出来的坐标单位是 m 
%% 这里的坐标是美标，需要在正式的代码中转换为俄标
%% 具体参数的定义详见 Model_1984_NASA 5.1-39
clc;clear;
Weight = 16638.0;   % 单位 lb
b = 4;              % 单位 1
Wb = 256.9;         % 单位 lb
FSMR = 341.2;       % 单位 INS
FSCG = 355.9;       % 单位 INS
WLMR = 315.0;       % 单位 INS
WLCG = 248.2;       % 单位 INS
BLMR = 0;           % 单位 INS
BLCG = 0;           % 单位 INS
ft2m = 0.3048;      % 这是英尺到米的转换

WBD = Weight - b * Wb;
FSCGB = (Weight * FSCG - b * Wb * FSMR) / WBD;
WLCGB = (Weight * WLCG - b * Wb * WLMR) / WBD;
BLCGB = (Weight * BLCG - b * Wb * BLMR) / WBD;
disp("FSCGB");
disp(FSCGB);
disp("WLCGB");
disp(WLCGB);
disp("BLCGB");
disp(BLCGB);

xh = (FSCGB - FSMR) / 12 * ft2m;
yh = (BLCGB - BLMR) / 12 * ft2m;
zh = (WLCGB - WLMR) / 12 * ft2m;

disp('Xh');
disp(xh);
disp((FSCGB - FSMR) / 12);
disp('Yh');
disp(yh);
disp((BLCGB - BLMR) / 12);
disp('Zh');
disp(zh);
disp((WLCGB - WLMR) / 12);

%% 下面是直升机质量和转动惯量张量的单位换算公式
%% 转动惯量的具体方向已经转换为俄标
g = 9.81;           % 重力加速度，单位 m/s^2
lb2kg = 0.454;      % 磅和千克的换算
lbf2New = 4.45;     % 磅力和牛顿的换算
inch2m = 0.0254;    % 英寸和米的换算

Weight = 16638;     % 直升机重量，单位 LB
% m = Weight * lb2kg;
% disp(m);
m = Weight * lbf2New / g;
disp('m');
disp(m);
Ixx = 68263;        % 直升机转动惯量，单位 LB·inch·s^2 
Ixx = Ixx * lbf2New * inch2m;
disp('Ixx');
disp(Ixx);
Iyy = 432719;       % 直升机转动惯量，单位 LB·inch·s^2
Iyy = Iyy * lbf2New * inch2m;
disp('Iyy');
disp(Iyy);
Izz = 465774;       % 直升机转动惯量，单位 LB·inch·s^2
Izz = Izz * lbf2New * inch2m;
disp('Izz');
disp(Izz);
Ixy = 18268;        % 直升机转动惯量，单位 LB·inch·s^2
Ixy = Ixy * lbf2New * inch2m;
disp('Ixy');
disp(Ixy);