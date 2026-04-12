%% 这是计算 alpha_TPP 的函数，alpha_TPP 是计算入流比和前进比的重要参数
%% alpha_TPP 的物理意义是自由来流与桨尖平面（TPP 平面或者 D-D平面）的夹角，nose down 方向为正
%% 函数的输入包括：
%% 1. 有量纲的直升机质点速度在体轴坐标系中的矢量 vec_vel，单位 m/s
%% 2. 有量纲的直升机桨盘后倒角与侧倾角 beta_1c 和 beta_1s，单位 rad
%% 函数的输出为：
%% 1. 有量纲的角度 alpha_TPP，单位 rad

function alpha_TPP = getAlpha_TPP(vec_vel,beta_1c,beta_1s)
%% delta 是主轴相对于体轴的偏转角，单位是 rad，方向性有待验证（20250822）
%% 这是桨轴坐标系到体轴坐标系的转换矩阵，具体的转换公式为：x = TTS * xs
delta = 3 * pi / 180;
TTS = [cos(delta), sin(delta),0;
          - sin(delta), cos(delta),0;
          0,0,1];
%% vec_nT 是桨尖平面所产生的推力在桨盘坐标系上的坐标(同样也是桨尖平面的法向)
vec_nT = [- tan(beta_1c);1;tan(beta_1s)];
vec_nT = 1 / norm(vec_nT).* vec_nT;
%% 下面将这个坐标转换到体轴坐标系上
vec_nT = TTS * vec_nT;
%% 下面是速度方向的单位矢量在体轴坐标系上的坐标
if norm(vec_vel) < .01
    vec_nvel = zeros(3,1);
else
    vec_nvel = vec_vel / norm(vec_vel);
end
%% 下面计算 alpha_TPP
alpha_TPP = asin(vec_nT' * vec_nvel);
end

