%% 这是桨盘平面诱导速度分布的模型 
%% 模型输入为：
%% 无量纲径向坐标 radius，通过 R 进行无量纲化
%% 诱导速度分布系数向量，alpha_para_c，alpha_para_s
%% 周相角 psi
%% 维度 m_max 和 n_num
%% 模型输出为：
%% 在极坐标 (radius,psi) 下的无量纲诱导速度 vz （vz 通过 Omega * R 进行无量纲化）

function vel_vz = vz(radius, psi,m_max,n_num,alpha_para_c,alpha_para_s)
r_max = m_max;
j_num = n_num;
vel_vz = 0;
for r = 0:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        if r > 0
            vel_vz = vel_vz + nP(r,j,sqrt(1 - radius .* radius)) ...
                 * (alpha_para_c(r * j_num + count_j) * cos(r * psi) ...
                    + alpha_para_s((r - 1) * j_num + count_j) * sin(r * psi));
        else
            vel_vz = vel_vz + nP(r,j,sqrt(1 - radius .* radius)) ...
                 * alpha_para_c(r * j_num + count_j) * cos(r * psi);
        end
    end
end
end