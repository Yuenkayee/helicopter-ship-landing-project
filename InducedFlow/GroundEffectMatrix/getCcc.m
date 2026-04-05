function Ccc = getCcc(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h)
r_max = m_max;
p_max = m_max;
j_num = n_num;
i_num = n_num + 1;

% 这里先整理 r,j,l,k 的递增顺序，再整理递增律 20250602
% 需要补充换行逻辑 20250602
Ccc = [];
for r = 0:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        Ccc_row = [];
        for p = 0:p_max
            for count_i = 1:i_num
                i = p + 2 * count_i - 1;
                if r == 0
                    ccc = 1 / 2 / pi * psF1(j,p,i,delta,Psi,alpha_TPP,h,chi_e);
                else
                    ccc = 1 / pi * psF2(r,j,p,i,delta,Psi,alpha_TPP,h,chi_e);
                end
                Ccc_row = [Ccc_row,ccc];
            end
        end
        Ccc = [Ccc;Ccc_row];
    end
end

end
%% 下面是三重积分计算的具体过程，需要仔细检查 20250602

function integratResult = psF1(j,p,i,delta,Psi,alpha_TPP,h,chi_e)
psf1 = @(psi) nuF1(j,p,i,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = integral(psf1,0,2*pi,'ArrayValued',true);
end

function integratResult = psF2(r,j,p,i,delta,Psi,alpha_TPP,h,chi_e)
psf2 = @(psi) nuF2(r,j,p,i,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = integral(psf2,0,2*pi,'ArrayValued',true);
end

function fToBeIntegrate = nuF1(j,p,i,psi,delta,Psi,alpha_TPP,h,chi_e)
nuf1 = @(nu) nP(0,j,nu) * epF(p,i,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf1,0,1,'ArrayValued',true);
end

function fToBeIntegrate = nuF2(r,j,p,i,psi,delta,Psi,alpha_TPP,h,chi_e)
nuf2 = @(nu) nP(r,j,nu) * cos(r * psi) * epF(p,i,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf2,0,1,'ArrayValued',true);
end


function fToBeIntegrate = epF(p,i,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
epf = @(epsilon) pzF(p,i,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(epf,0,Inf,'ArrayValued',true);
end

function fToBeIntegrate = pzF(p,i,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
pzf = @(epsilon,nu,psi) f(p,i,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = partialOnz(pzf,epsilon,nu,psi,chi_e);
end

function fToBePartial = f(p,i,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
eta = epsilon * cos(chi_e) / nu; % 这里 nu 和 chi_e 的转化关系公式待检查 20250603
[nu_hat,eta_hat,psi_hat] = EB2EG(nu,eta,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBePartial = nP(p,i,nu_hat) * nQ(p,i,1i * eta_hat) * cos(p * psi_hat);
end