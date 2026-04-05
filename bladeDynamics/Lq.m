%% 这是第 q 支叶片上的叶素升力分布
%% 函数的输入包括：
%% 有量纲的径向坐标 r
%% 该桨叶转过的角度 psi
%% 总距和变距的合输入在桨叶所处相位和径向坐标处的值 theta （可以通过 Theta 函数计算得到）
%% 有量纲的自由来流的速度 Vx, Vz(美标方向)
%% 有量纲个的桨盘诱导速度分布 vz
%% 桨叶挥舞角 beta
%% 桨叶挥舞角速度 dbeta

%% 这里考虑了铰链的偏置，含有偏置量 e,并认为在该偏置质量以内，没有升力产生

function lq = Lq(r,theta,alpha_s,Vx,Vz,vz,beta,dbeta,psi)
ft2m = 0.3048;              % 这是英尺到米的转换
rho = 1.225;                % 单位：kg / m^-3  这是空气密度
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度
Cl    = 12.50;              % 主桨翼型的升力系数， 单位 1
chord = 1.75;               % 单位：ft         这是旋翼叶片的弦长
chord = chord * ft2m;
ca = cos(alpha_s);
sa = sin(alpha_s);
sp = sin(psi);
cp = cos(psi);
e  = 5.08;                  % 单位：ft         这是旋翼根部开始的位置
e  = e * ft2m;

if r >=e
    lq = .5 * rho * Cl * chord * ((Omega * r + (Vx * ca - Vz * sa) * sp)^2 * theta...
        - (Omega * r + (Vx * ca - Vz * sa) * sp) * (Vx * sa + Vz * ca + vz + dbeta * r...
        + (Vx * ca - Vz * sa) * cp * beta));
else
    lq = 0;
end

end