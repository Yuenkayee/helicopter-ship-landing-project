function Gam_s = getGamma_s(m_max,n_num,g_0,g_c,g_s)
p_max = m_max;
i_num = n_num + 1;

%% 下面计算 Gam_s
Gam_s = [];
for p = 1:p_max
    for count_i = 1:i_num
        i = p + 2 * count_i - 1;
        gam_s = 1 / pi * psF(p,i,g_0,g_c,g_s);
        Gam_s = [Gam_s;gam_s];
    end
end
end

function integratResult = psF(p,i,g_0,g_c,g_s)
psf = @(psi_hat) nuF(p,i,psi_hat,g_0,g_c,g_s);
integratResult = integral(psf,0,2 * pi,'ArrayValued',true);
end

function fToBeIntegrate = nuF(p,i,psi_hat,g_0,g_c,g_s)
nuf = @(nu_hat) f(p,i,nu_hat,0,psi_hat,g_0,g_c,g_s);
fToBeIntegrate = integral(nuf,0,1,'ArrayValued',true);
end

function fToBeValued = f(p,i,nu_hat,eta_hat,psi_hat,g_0,g_c,g_s)
fToBeValued = nP(p,i,nu_hat) * sin(p * psi_hat) * getgVel(nu_hat,eta_hat,psi_hat,g_0,g_c,g_s);
end