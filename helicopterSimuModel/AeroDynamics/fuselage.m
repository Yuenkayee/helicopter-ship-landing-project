%% 这是直升机机身的气动模型
%% 模型的实现通过函数 fuselage_ref，接口转换通过模型主函数实现
%% 接口转换的主要工作为：
%%  1. 对齐单位：fuselage_ref 当中的单位是美标（具体参考 NASA_Model_1984 ），fuselage 当中的单位是国际标准
%%  2. 对齐坐标系方向：fuselage_ref 当中的方向是美标坐标系， fuselage 当中的方向是俄标坐标系（特别注意阻力的正方向定义，气动力需要单独对齐）
%%  3. 对齐变量含义与相应的变量，fuselage_ref 内部的变量采用 NASA_Model_1984 命名，外部的变量命名参考统一标准，这两者需要对齐
%%  4. 检查是否需要对外部函数进行调整，例如入流角是否需要作为输出传递
%% 模型的输出为机身气动力在体轴上的分布 Fmf 和 体轴攻角 ALFWF，其中 Fmf 单位 牛顿，坐标系是俄标坐标系， ALFMF 单位 DEG
%% 输入与输出都是列向量

function [Fmf, ALFWF] = fuselage(ROTOR_para, GUST_para, MOTION_para)
lbf2New = 4.45;             % 磅力到牛顿的换算
rad2Deg = 180 / pi;         % 弧度到度的转换
%% 下面调用模型函数
[XYZWF,ALFWF] = fuselage_ref(ROTOR_para, GUST_para, MOTION_para);

%% 下面对输出结果进行转换(美标转俄标)
%% 目前根据 model_1984_nasa 的相关信息， XYZWF 是按照体轴坐标系的正方向来确定正方向的，不是按照升阻侧力的定义来规定正方向的
Fmf = [XYZWF(1); - XYZWF(3); XYZWF(2)] .* lbf2New;
ALFWF = ALFWF * rad2Deg;
end