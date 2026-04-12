%% 这是直升机平尾的气动模型的文献版本，按照 Model_1984_NASA 进行规划
%% 外部向目标模型的接口引入和适配在 horizontalTail.m 文件中实现
%% 要注意的是，该模型内部的变量单位是：美制单位（英尺，磅等）
%% 模型的输入输出均是是美制单位的量，在 horizontalTail.m 当中完成变量单位转换的工作
%% 模型的输入输出的坐标系均是美标，在 horizontalTail.m 当中完成美标和俄标的转换
%% 模型的输入和输出详见 /text_ref.horizontalTailRef.txt
%% 为了简化起见，只计算平尾的气动力矩（纵向力矩），不计算平尾的气动力，另外，力矩的正方向标定参见 Model_1984_NASA，在外部需要对齐

function LMNH1 = horizontalTail_ref(ROTOR_para, FUSELAGE_para, GUST_para, MOTION_para)
%% 一些常量和变量的赋值
OMGTMR = 27.0;
RMR = 26.83;
rho = 2.3769e-03;  % 空气密度 单位 slug/ft^3
FSH1 = 700.1;
WLH1 = 244.0;
BLH1 = 0;
SAH1 = 45.0;
FSCGB = 356.8677;
WLCGB = 243.8027;
BLCGB = 0;
rad2Deg = 180 / pi;         % 弧度到度的转换

[DWSHMR, CHIPMR, AIFMR] = deal(ROTOR_para(1),ROTOR_para(2),ROTOR_para(3));
ALFWF = FUSELAGE_para(1);
[VXGH1, VYGH1, VZGH1] = deal(GUST_para(1), GUST_para(2), GUST_para(3));
[VXB,VYB,VZB,p,q,r] = deal(MOTION_para(1), MOTION_para(2), MOTION_para(3),MOTION_para(4), MOTION_para(5), MOTION_para(6));

FHT1 = (FSH1 - FSCGB) / 12;
WHT1 = (WLH1 - WLCGB) / 12;
BHT1 = (BLH1 - BLCGB) / 12;

VXMRH1 = DWSHMR * OMGTMR * RMR * EKXH1(CHIPMR, AIFMR);
VYMRH1 = 0;
VZMRH1 = -DWSHMR * OMGTMR * RMR * EKZH1(CHIPMR, AIFMR);

KQH1 = sqrt(QH1QWF(ALFWF));

VZNFH1 = - VXB / 57.3 * EPSH1(ALFWF) * KQH1;    % 暂时不考虑下洗流的延迟效应（原模型里有计算）

VXIH1 = VXMRH1;
VYIH1 = VYMRH1;
VZIH1 = VZMRH1 + VZNFH1;

VXH1 = (VXB + VXGH1) * KQH1 - q * WHT1 + r * BHT1 + VXIH1;
VYH1 = (VYB + VYGH1) * KQH1 + p * WHT1 - r * FHT1 + VYIH1;
VZH1 = (VZB + VZGH1) * KQH1 + q * FHT1 - p * BHT1 + VZIH1;

QH1 = .5 * rho * (VXH1 * VXH1 + VYH1 * VYH1 + VZH1 * VZH1);

sa = VZH1 / sqrt(VXH1 * VXH1 + VZH1 * VZH1);
ca = VXH1 / sqrt(VXH1 * VXH1 + VZH1 * VZH1);
ALFH1 = atan(VZH1 / abs(VXH1));
% 下面是 BETH1 的计算，后面需要用到这个 BETH1 的正余弦值
% BETH1 = atan(VYH1 / sqrt(VXH1 * VXH1 + VZH1 * VZH1));
sb = VYH1 / sqrt(VXH1 * VXH1 + VZH1 * VZH1 + VYH1 * VYH1);
cb = sqrt(VXH1 * VXH1 + VZH1 * VZH1) / sqrt(VXH1 * VXH1 + VZH1 * VZH1 + VYH1 * VYH1);

XYZH1 = [ca * cb, ca * sb , -sa; sb, -cb, 0; sa * cb, sa * sb, ca] ...
            * [-QH1 * SAH1 * CDH1(abs(ALFH1) * rad2Deg); 0 ; -QH1 * SAH1 * CLH1(ALFH1 * rad2Deg)];

LMNH1 = [XYZH1(2) * WHT1 - XYZH1(3) * BHT1; - XYZH1(1) * WHT1 + XYZH1(3) * FHT1; 0];

end

function ekxh1 = EKXH1(CHIPMR, AIFMR)
    if CHIPMR <= 10.0
        ekxh1 = CHIPMR / 10 * (-0.2) + 0.0033 * AIFMR * AIFMR - 0.0467 * AIFMR - 0.4000;
    elseif  (CHIPMR > 10) && (CHIPMR <= 80)
        ekxh1 = 0.0262 * (CHIPMR - 10) - 0.6 + 0.0033 * AIFMR * AIFMR - 0.0467 * AIFMR;
    else 
        ekxh1 = (0.0018 * AIFMR - 0.0662) * (CHIPMR - 80) + EKXH1(80, AIFMR);
    end
end

function ekzh1 = EKZH1(CHIPMR, AIFMR)
    if CHIPMR <= 20
        ekzh1 = (-0.0033 * AIFMR + 0.0750) * CHIPMR + 0.0758 * AIFMR + 0.3500;
    elseif (CHIPMR > 20) && (CHIPMR <= 70)
        ekzh1 = (0.0004 * AIFMR + 0.0054) * (CHIPMR - 20) + EKZH1(20, AIFMR);
    else
        ekzh1 = (0.0002 * AIFMR + -0.0257) * (CHIPMR - 70) + EKZH1(70, AIFMR);
    end
end

function qh1qwf = QH1QWF(ALFWF)
    if (ALFWF <= -25) || (ALFWF >= 25)
        qh1qwf = 1;
    elseif (ALFWF > -25) && (ALFWF <= -15)
        qh1qwf = - 0.0028 * ALFWF * ALFWF - 0.1360 * ALFWF - 0.6500;
    elseif (ALFWF > -15) && (ALFWF <= 10)
        qh1qwf = 0.76;
    else 
        qh1qwf = (1.0 - 0.76) / 15 * (ALFWF - 10) + QH1QWF(10);
    end
end

function epsh1 = EPSH1(ALFWF)
    epsh1 = -3.1212e-05 * ALFWF * ALFWF * ALFWF + 2.8991e-04 * ALFWF * ALFWF - 0.0094 * ALFWF + 0.4662;
end

function clh1 = CLH1(ALFH1)
    if ALFH1 <= -15
        clh1 = [-0.0202,-1.3345] * [ALFH1;1];
    elseif (ALFH1 > -15) && (ALFH1 < 15)
        clh1 = 2 * CLH1(15) / 30 * ALFH1;
    else
        clh1 = - CLH1(-ALFH1);
    end
end

function cdh1 = CDH1(ABSALFH1)
    if ABSALFH1 <= 10
        cdh1 = (0.04 - 0.01) / 10 * ABSALFH1 + 0.01;
    elseif ABSALFH1 > 10 && ABSALFH1 <= 20
        cdh1 = (0.36 - 0.04) / 10 * (ABSALFH1 - 10) + CDH1(10);
    else
        cdh1 = (0.43 - 0.36) / 10 * (ABSALFH1 - 20) + CDH1(20);
    end
end