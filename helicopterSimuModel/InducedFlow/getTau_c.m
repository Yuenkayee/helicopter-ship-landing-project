%% 这是计算参数 tau_c 的具体方法
function tau_c = getTau_c(m_max,n_num,t,inputs,states,alpha_para)
%% 首先需要引入 UH60 的相关参数
ft2m = 0.3048;              % 这是英尺到米的转换
R = 26.83;                  % 单位：ft         这是旋翼叶片的半斤
R = R * ft2m;
Omega = 27;                 % 单位：rad .s^-1  这是旋翼的转动角速度
rho = 1.225;                % 单位：kg / m^-3  这是零高度海拔下的大气密度
%% 下面对关键参数进行赋值
%% 需要对各个参数进行赋值
[theta_0,theta_s,theta_c] = ...
    deal(inputs(1),inputs(2),inputs(3));
[alpha_TPP, betas, dbetas, Vx, Vz] = ...
    deal(states(1), states(2:5), states(6:9),states(10), states(11));
[alpha_para_c,alpha_para_s] = ...
    deal(alpha_para(1:(m_max + 1) * n_num) ,alpha_para((m_max + 1) * n_num + 1:(2 * m_max + 1) * n_num));

%% 下面是计算具体的参数 tau 
psi_0 = t * Omega;
tau_c = [];
for m = 0:m_max
    for count_n = 1:n_num
        n = m + 2 * count_n - 1;
        tau = 0;
        for q = 1:4
            psi = Psi(q , psi_0);
            vel_vz = @(r) Omega * R * vz(r, psi, m_max, n_num, alpha_para_c, alpha_para_s);
            theta = @(r) Theta(psi, theta_0, theta_c, theta_s, r);
            Lqr = @(r) Lq(r * R, theta(r), alpha_TPP, Vx, Vz, vel_vz(r), betas(q), dbetas(q), psi);
            % 注意，这里的 tau
            % 的计算公式（或者无地面影响的诱导速度的计算公式）待商定
            % 两个参考模型分别是（Model_1989,P23）和 (Model_1999,P27)
            % 考虑到 Model 1999 中关于地效的矩阵计算依赖 tau 的值，这里为了保证模型的统一，
            % 采用 Model_1999 中的无地效诱导速度模型，并按照相类似的方式计算 tau
            funToBeInt = @(r) Lqr(r) / rho / Omega / Omega / R / R / R * nP(m,n,nu(r));
            if (m ~= 0)
                tau = tau + 1 / pi * integral(funToBeInt,0,1,'ArrayValued',true) * cos(m * psi);
            else
                tau = tau + 1 / 2 / pi * integral(funToBeInt,0,1,'ArrayValued',true);
            end
        end
        tau_c = [tau_c;tau];
    end
end
end

function v = nu(r)
v = sqrt(1 - r .* r);
end