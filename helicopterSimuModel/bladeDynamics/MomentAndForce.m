%% 这是计算直升机所受力矩的函数，由于假定尾桨可以平衡主桨所造成的反矩，因此这里指输出 Mx 和 My

function [Fm,Mm] = MomentAndForce(beta_1s,beta_1c,thrust)
%% 下面是桨盘中心在体轴坐标系中的坐标，具体计算详见本文件夹下的 multiCal.m，参考文献见 model_1984_NASA
xm = 0.3980;
ym = 1.8084;
zm = 0;
pos = [xm;ym;zm];

%% 下面是一些重要的参数
ft2m = 0.3048;              % 这是英尺到米的转换
slug2kg = 14.5939;          % 这是 slug 到 kg 的转换
k = 4;                      % 旋翼叶片数
Mb = 86.7;                  % 单位：slug.ft    这是旋翼相对于铰链的静矩
Mb = Mb * slug2kg * ft2m;
e  = 5.08;                  % 单位：ft         这是旋翼根部开始的位置
e  = e * ft2m;
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度

%% delta 是主轴相对于体轴的偏转角，单位是 rad，方向性有待验证（20250822）方向没有问题（20250909）
delta = 3 * pi / 180;
%% 体轴系到桨轴系的坐标转换矩阵如下，根据《直升机飞行动力学》，体轴坐标到桨轴坐标的变换为 x = TTS * xs (20250909)
TTS = [cos(delta), sin(delta),0;
          - sin(delta), cos(delta),0;
          0,0,1];

%% vec_nT 是桨尖平面所产生的推力在桨盘坐标系上的方向
vec_nT = [- tan(beta_1c);1;tan(beta_1s)];
vec_nT = 1 / norm(vec_nT).* vec_nT;

%% vec_nHTS 是向量 [-H;T;S]，即桨尖平面所产生的推力在桨盘坐标系上的分布，Fm 是桨尖平面所产生的推力在体轴坐标系上的分布
vec_nHTS = thrust.* vec_nT;
Fm = TTS * vec_nHTS;

%% 下面计算由于偏置引起的桨毂力矩
MGx = k * e / 2 * Mb * Omega * Omega * beta_1s; % 原公式所用的角度符号是 b1s
MGz = k * e / 2 * Mb * Omega * Omega * beta_1c; % 原公式所用的角度符号是 a1s

%% 下面计算旋翼空气动力在体轴系的力矩
Mm = TTS * [MGx;0;MGz] + cross(pos,Fm);
end