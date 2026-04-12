%% 这是针对众多数据进行拟合的函数，主要拟合的对象是机身，平尾的数据
%% 下面是机身数据
%% TALBLE 2.5.3 FIGURE 2.5.3
clc; clear;
ALFWF = linspace(-30,30,13);
DQFMP = [45.08, 37.58, 31.68, 27.48, 25.06 23.58 23.58 25.08 27.58, 31.29, 36.58, 43.08, 51.08];
p253 = polyfit(ALFWF,DQFMP,2);
disp("TALBLE 2.5.3: ");
disp(p253);
%% TALBLE 2.5.4 FIGURE 2.5.4
PSABWF = linspace(0, 30, 7);
DDQFMP = [0.0, 1.0, 4.0, 9.0, 16.3, 20.0, 38.5];
p254 = polyfit(PSABWF,DDQFMP,2);
disp("TALBLE 2.5.4: ");
disp(p254);
%% TALBLE 2.5.5 FIGURE 2.5.5
PSABWF = linspace(0, 30, 7);
DDQFMP = [0.0, 11.0, 23.0, 35.0, 50.0, 65.0, 72.0];
p255 = polyfit(PSABWF,DDQFMP,1);
disp("TALBLE 2.5.5: ");
disp(p255);
%% TALBLE 2.5.6 FIGURE 2.5.6
ALFWF = linspace(-30, 30, 13);
LQFMP = [-70.0, -52.0, -35.0, -25.0, -13.0, -5.0, 1.0, 10.0, 20.0, 25.0, 30.0, 34.0, 37.0];
p256 = polyfit(ALFWF,LQFMP,2);
disp("TALBLE 2.5.6: ");
disp(p256);
%% TALBLE 2.5.7 FIGURE 2.5.7
PSIWF = linspace(-30, 30, 13);
DLQFMP = [30.0, 20.0, 12.0, 7.0, 3.0, 2.0, 0.0, 2.0, 5.0, 10.0, 15.0, 22.0, 30.0];
p257 = polyfit(PSIWF,DLQFMP,2);
disp("TALBLE 2.5.7: ");
disp(p257);
%% TALBLE 3.5.1 FIGURE 3.5.1
AIFMR = [-6, 0, 6];
EKXH1 = [0.0, -0.4, -0.56];
p351 = polyfit(AIFMR,EKXH1,2);
disp("TALBLE 3.5.1: ");
disp(p351);
% AIFMR = 0 DEG 时
CHIPMR = 10:10:80;
EKXH1 = [-0.6, -0.2, 0.12, 0.36, 0.6, 0.83, 1.06, 1.3];
p351 = polyfit(CHIPMR,EKXH1,1);
disp("TALBLE 3.5.1: ");
disp(p351);
% 下面解决第三段关于 AIFMR 变化的问题
AIFMR = [-6, 0, 6];
k = [- 1.55 / 20.0, -1.3 / 20.0, -1.12 / 20.0];
p351 = polyfit(AIFMR,k,1);
disp("TALBLE 3.5.1: ");
disp(p351);
%% TALBLE 3.5.2 FIGURE 3.5.2
% 下面处理第一段直线的问题
% 起始点位置关于 AIFMR 的关系
AIFMR = [-6, 0, 6];
startPos = [-0.13, 0.4, 0.78];
p352 = polyfit(AIFMR,startPos,1);
disp("TALBLE 3.5.2: ");
disp(p352);
% 第一段斜率关于 AIFMR 的关系
AIFMR = [-6, 0, 6];
k = [(1.8 + 0.13) / 20, (1.84 - 0.4) / 20, (1.91 - 0.78) / 20];
p352 = polyfit(AIFMR,k,1);
disp("TALBLE 3.5.2: ");
disp(p352);
% 第二段斜率关于 AIFMR 的关系
AIFMR = [-6, 0, 6];
k = [(1.94 - 1.8) / 50, (2.14 - 1.84) / 50, (2.28 - 1.91) / 50];
p352 = polyfit(AIFMR,k,1);
disp("TALBLE 3.5.2: ");
disp(p352);
% 第三段斜率关于 AIFMR 的关系
AIFMR = [-6, 0, 6];
k = [(1.14 - 1.94) / 30, (1.35 - 2.14) / 30, (1.56 - 2.28) / 30];
p352 = polyfit(AIFMR,k,1);
disp("TALBLE 3.5.2: ");
disp(p352);
%% TALBLE 3.5.3 FIGURE 3.5.3
% 第一段二次曲线关于 AIFMR 的关系
AIFMR = [-25, -20, -15];
QH1QWF = [1.0, 0.95, 0.76];
p353 = polyfit(AIFMR,QH1QWF,2);
disp("TALBLE 3.5.3: ");
disp(p353);
%% TALBLE 3.5.4 FIGURE 3.5.4
AIFMR = -30:5:30;
EPSH1 = [1.8, 1.4, 1.1, 0.8, 0.55, 0.5, 0.45, 0.4, 0.38, 0.33, 0.19, -0.12, -0.4];
p354 = polyfit(AIFMR,EPSH1,3);
disp("TALBLE 3.5.4: ");
disp(p354);
%% TALBLE 3.5.5 FIGURE 3.5.5
% 第一段曲线的拟合
ALFH1 = -30:5:-15;
CLH1 = [-0.745, -0.795, -0.95, -1.03];
% , -0.71, -0.355, 0, 0.355, 0.71, 1.03, 0.95, 0.795, 0.745]
p355 = polyfit(ALFH1,CLH1,1);
disp("TALBLE 3.5.5: ");
disp(p355);
%% TALBLE 3.5.6 FIGURE 3.5.6

%% testing model 
for ALFH1 = -30 :.1: 30
    cdh1 = CDH1_(abs(ALFH1));
    plot(ALFH1, cdh1, 'bo');
    hold on;
end

function cdh1 = CDH1_(ABSALFH1)
    if ABSALFH1 <= 10
        cdh1 = (0.04 - 0.01) / 10 * ABSALFH1 + 0.01;
    elseif ABSALFH1 > 10 && ABSALFH1 <= 20
        cdh1 = (0.36 - 0.04) / 10 * (ABSALFH1 - 10) + CDH1_(10);
    else
        cdh1 = (0.43 - 0.36) / 10 * (ABSALFH1 - 20) + CDH1_(20);
    end
end