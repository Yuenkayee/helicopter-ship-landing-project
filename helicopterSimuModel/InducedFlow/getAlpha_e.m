function alpha_e = getAlpha_e(V_inf,alpha_TPP,lambda)
%% 下面计算 lambda 和 mu
mu = V_inf * cos(alpha_TPP);

%% 下面计算 alpha_e
alpha_e = atan(lambda / mu);
end

