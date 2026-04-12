%% 这是直升机平尾的气动模型
%% 模型的实现通过函数 horizontalTail_ref，接口转换通过模型主函数实现
%% 接口转换的主要工作为：
%%  1. 对齐单位：horizontalTail_ref 当中的单位是美标（具体参考 NASA_Model_1984 ），horizontalTail 当中的单位是国际标准
%%  2. 对齐坐标系方向：horizontalTail_ref 当中的方向是美标坐标系， horizontalTail 当中的方向是俄标坐标系（特别注意阻力的正方向定义，气动阻力需要单独对齐）
%%  3. 对齐变量含义与相应的变量，horizontalTail 内部的变量采用 NASA_Model_1984 命名，外部的变量命名参考统一标准，这两者需要对齐
%%  4. 检查是否需要对外部函数进行调整，例如入流角是否需要作为输出传递
%% 模型的输出为平尾气动力矩在体轴上的分布 Mmh ，其中 Mmh 单位 牛顿米，坐标系是俄标坐标系
%% 输入与输出都是列向量
function Mmh = horizontalTail(ROTOR_para, FUSELAGE_para, GUST_para, MOTION_para)
    %% 一些常量的赋值
    lbf2New = 4.45;             % 磅力到牛顿的换算
    ft2m = 0.3048;              % 这是英尺到米的转换（可以用做速度转换）
    %% 下面调用模型函数
    LMNH1 = horizontalTail_ref(ROTOR_para, FUSELAGE_para, GUST_para, MOTION_para);
    %% 下面进行输出接口的接口转换(美标转俄标)
    Mmh = [LMNH1(1); - LMNH1(3); LMNH1(2)] .* lbf2New .* ft2m;