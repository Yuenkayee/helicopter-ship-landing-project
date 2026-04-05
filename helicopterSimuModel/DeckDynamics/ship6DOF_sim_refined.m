
%% 这是模拟船体晃动的函数，暂时由gpt给出，后续需要根据具体模型进行细化
function ship6DOF_sim
    %—— 1. 参数定义 ——————————————————————————————————————————
    % 刚体质量和惯性（示例值，可替换为文献 [24,25] 中给出的具体参数）
    m    = 1e6;             % kg
    Ixx  = 2e8; Iyy = 3e8; Izz = 4e8;  % kg·m^2

    % 6×6 质量矩阵 M
    M = diag([m, m, m, Ixx, Iyy, Izz]);

    % 附加质量矩阵 A （简化为零矩阵；真实模型可从条带理论计算）
    A = zeros(6);

    % 科氏—离心矩阵 C(ν) 简化：直接使用零矩阵
    C = @(nu) zeros(6);

    % 阻尼矩阵 B(ν) （线性阻尼示例）
    B = diag([1e5,1e5,1e5, 1e7,1e7,1e7]);

    % 重力／浮力恢复力 g(η) —— 线性恢复可采用 g = Kη，但此处先简化为零
    g_eta = @(eta) zeros(6,1);

    % 控制力 τ （无人控制，设为零向量）
    tau = @(t,eta,nu) zeros(6,1);

    % 波浪激励 F_D&I(t,η,ν) —— 简单正弦激励示例
    F_DI = @(t,eta,nu) [0;
                        0;
                        1e5 * sin(0.1*t);   % 在 heave 方向施加正弦力
                        0;
                        5e6 * sin(0.15*t);  % 在 pitch 方向施加正弦矩
                        0];

    %—— 2. ODE 求解 —————————————————————————————————————————
    tspan = [0 150];               % 仿真时间 0–150 s
    x0    = zeros(12,1);           % 初始状态：η=0, ν=0

    opts = odeset('RelTol',1e-6,'AbsTol',1e-8);
    [T, X] = ode45(@shipDynamics, tspan, x0, opts);

    %—— 3. 绘图：η 的六个分量纵向排列 ——————————————————————
    ETA = X(:,1:6);  % 取前 6 列为 η = [xS,yS,zS,ΦS,θS,ψS]
    labels = {'x_S (m)','y_S (m)','z_S (m)',...
              '\Phi_S (rad)','\theta_S (rad)','\psi_S (rad)'};

    figure('Name','Ship 6DOF Motion','NumberTitle','off');
    for k = 1:6
        subplot(6,1,k);
        plot(T, ETA(:,k), 'LineWidth',1.2);
        ylabel(labels{k});
        if k==1
            title('η 的六个状态量随时间的变化');
        end
        if k==6
            xlabel('Time (s)');
        end
        grid on;
    end

    %% —— 4. 动力学方程子函数 —————————————————————————————————
    function xdot = shipDynamics(t, x)
        % x(1:6) = η, x(7:12) = ν
        eta = x(1:6);
        nu  = x(7:12);

        %—— 4.1 坐标变换 J(η) — 由 body 速度到 inertial 速度
        phi   = eta(4);
        theta = eta(5);
        psi   = eta(6);
        % 旋转矩阵 R_b2i (Z-Y-X 3-2-1 序列)
        R = [ cos(theta)*cos(psi),  cos(theta)*sin(psi), -sin(theta);
              sin(phi)*sin(theta)*cos(psi)-cos(phi)*sin(psi), ...
              sin(phi)*sin(theta)*sin(psi)+cos(phi)*cos(psi), ...
              sin(phi)*cos(theta);
              cos(phi)*sin(theta)*cos(psi)+sin(phi)*sin(psi), ...
              cos(phi)*sin(theta)*sin(psi)-sin(phi)*cos(psi), ...
              cos(phi)*cos(theta) ];
        % 欧拉角速率到角速度转换矩阵
        T_ang = [1, sin(phi)*tan(theta),  cos(phi)*tan(theta);
                 0, cos(phi),           -sin(phi);
                 0, sin(phi)/cos(theta),  cos(phi)/cos(theta)];
        J = [ R, zeros(3); zeros(3), T_ang ];

        %—— 4.2 计算状态导数 —————————————————————————————
        eta_dot = J * nu;  % η̇ = J(η)·ν

        % 科氏—离心项、阻尼、恢复、激励
        coriolis = C(nu) * nu;
        damping  = B * nu;
        restoring= g_eta(eta);
        ctrl     = tau(t,eta,nu);
        waveF    = F_DI(t,eta,nu);

        nu_dot = M \ ( ctrl + waveF - coriolis - damping - restoring );

        xdot = [eta_dot; nu_dot];
    end
end