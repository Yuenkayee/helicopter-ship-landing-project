%% 这是直升机机身的气动模型的文献版本，按照 Model_1984_NASA 进行规划
%% 外部向目标模型的接口引入和适配在 fuselage.m 文件中实现
%% 要注意的是，该模型内部的变量单位是：美制单位（英尺，磅等）
%% 模型的输入输出均是是美制单位的量，在 fuselage.m 当中完成变量单位转换的工作
%% 模型的输入输出的坐标系均是美标，在 fuselage.m 当中完成美标和俄标的转换
%% 模型的输入和输出详见 /text_ref.fuselageRef.txt, 本模型做了适当简化
%% 为了简化起见，只计算机身的气动力，不计算机身的气动力矩，另外，力的正方向标定参见 Model_1984_NASA，在外部需要对齐

function [XYZWF,ALFWF] = fuselage_ref(ROTOR_para, GUST_para, MOTION_para)
%% 一些常量和变量的赋值
OMGTMR = 27.0;
RMR = 26.83;
rho = 2.3769e-03;  % 空气密度 单位 slug/ft^3
rad2Deg = 180 / pi;
[DWSHMR, CHIPMR, AIFMR] = deal(ROTOR_para(1),ROTOR_para(2),ROTOR_para(3));
[VXGWF, VYGWF, VZGWF] = deal(GUST_para(1), GUST_para(2), GUST_para(3));
[VXB,VYB,VZB] = deal(MOTION_para(1), MOTION_para(2), MOTION_para(3));

%% 下面是具体的计算
VXIWF = EKXWF(CHIPMR, AIFMR) * DWSHMR * OMGTMR * RMR;
VYIWF = 0.0;
VZIWF = - EKZWF(CHIPMR, AIFMR) * DWSHMR * OMGTMR * RMR;

VXWF = VXB + VXGWF + VXIWF;
VYWF = VYB + VYGWF + VYIWF;
VZWF = VZB + VZGWF + VZIWF;

ALFWF = atan(VZWF / abs(VXWF));
BETAWF = atan(VYWF / sqrt(VXWF * VXWF + VZWF * VZWF));
PSIWF = - BETAWF;
QWF = 1 / 2 * rho * (VXWF * VXWF + VYWF * VYWF + VZWF * VZWF);

DQFTOT = DQFMP(ALFWF * rad2Deg) + DDQFMP(abs(PSIWF * rad2Deg));
YQFTOT = YQFMP(PSIWF * rad2Deg);
LQFTOT = LQFMP(ALFWF * rad2Deg) + DLQFMP(PSIWF * rad2Deg);

ca = cos(ALFWF);
cb = cos(BETAWF);
sa = sin(ALFWF);
sb = sin(BETAWF);
XYZWF = [ca * cb, ca * sb, - sa; sb, - cb, 0; sa * cb, sa * sb, ca] ...
        * [- DQFTOT * QWF; -YQFTOT * QWF; -LQFTOT * QWF];
end

function ekxwf = EKXWF(CHIPMR, AIFMR)
    ekxwf = CHIPMR * 0.94 / 80 - AIFMR / 6 * 0.10;
end

function ekzwf = EKZWF(CHIPMR, AIFMR)
    ekzwf = (1.11 - 1.0) / 80 * (AIFMR / 6) * CHIPMR + 1.12 + (AIFMR / 6) * 0.02;
end

function dqfmp = DQFMP(ALFWF)
    dqfmp = 0.0271 * ALFWF * ALFWF + 0.1111 * ALFWF + 23.4943;
end

function ddqfmp = DDQFMP(PSABWF)
    ddqfmp = 0.0455 * PSABWF * PSABWF;
end

function yqfmp = YQFMP(PSIWF)
    yqfmp = PSIWF * 2.50;
end

function lqfmp = LQFMP(ALFWF)
    lqfmp = -0.0216 * ALFWF * ALFWF + 1.7176 * ALFWF + 4.2657;
end

function dlqfmp = DLQFMP(PSIWF)
    dlqfmp = 0.0323 * PSIWF * PSIWF;
end
