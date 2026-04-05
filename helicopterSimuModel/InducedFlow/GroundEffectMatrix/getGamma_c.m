function Gam_c = getGamma_c(m_max,n_num,g_0,g_c,g_s)
p_max = m_max;
i_num = n_num + 1;
Gam_c = [];
%% gamma_c 的计算
Gam_c = [];
for p = 0:p_max
    for count_i = 1:i_num
        i = p + 2 * count_i - 1;
        if p == 0
            gam_c = 1 / 2 / pi * psF2(i,g_0,g_c,g_s);
        else
            gam_c = 1 / pi * psF1(p,i,g_0,g_c,g_s);
        end
        Gam_c = [Gam_c;gam_c];
    end
end
end

function integratResult = psF1(p,i,g_0,g_c,g_s)
psf1 = @(psi_hat) nuF1(p,i,psi_hat,g_0,g_c,g_s);
integratResult = integral(psf1,0,2 * pi,'ArrayValued',true);
end

function integratResult = psF2(i,g_0,g_c,g_s)
psf2 = @(psi_hat) nuF2(i,psi_hat,g_0,g_c,g_s);
integratResult = integral(psf2,0,2 * pi,'ArrayValued',true);
end

function fToBeIntegrate = nuF1(p,i,psi_hat,g_0,g_c,g_s)
nuf1 = @(nu_hat) f1(p,i,nu_hat,0,psi_hat,g_0,g_c,g_s);
fToBeIntegrate = integral(nuf1,0,1,'ArrayValued',true);
end

function fToBeIntegrate = nuF2(i,psi_hat,g_0,g_c,g_s)
nuf2 = @(nu_hat) f2(i,nu_hat,0,psi_hat,g_0,g_c,g_s);
fToBeIntegrate = integral(nuf2,0,1,'ArrayValued',true);
end


function fToBeValued = f1(p,i,nu_hat,eta_hat,psi_hat,g_0,g_c,g_s)
fToBeValued = nP(p,i,nu_hat) * cos(p * psi_hat) * getgVel(nu_hat,eta_hat,psi_hat,g_0,g_c,g_s);
end

function fToBeValued = f2(i,nu_hat,eta_hat,psi_hat,g_0,g_c,g_s)
fToBeValued = nP(i,nu_hat) * getgVel(nu_hat,eta_hat,psi_hat,g_0,g_c,g_s);
end