%% 这是计算 矩阵 Ccs 的函数
%% 函数的输入包括压力分布的解的最大基频阶数 m_max，压力扰动项的径向分布的种数 n_num
%% 注意，这里必须仔细检查矩阵的头标脚标是否有误
%% 必须仔细检查矩阵的每行每列的头脚标递增顺序和递增律是否有误（20250603）

function Ccs = getCcs(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h)%GETACS 此处显示有关此函数的摘要
r_max = m_max;
p_max = m_max;
j_num = n_num;
i_num = n_num + 1;

Ccs = [];
%% Ccs 的计算 
for r = 0:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        Ccs_row = [];
        for p = 1:p_max
            for count_i = 1:i_num
                i = p + 2 * count_i - 1;
                if r == 0
                    ccs = 1 / 2 / pi * psF1(j,p,i,delta,Psi,alpha_TPP,h,chi_e);
                else
                    ccs = 1 / pi * psF2(r,j,p,i,delta,Psi,alpha_TPP,h,chi_e);
                end
                Ccs_row = [Ccs_row,ccs];
            end
        end
        Ccs = [Ccs;Ccs_row];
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
fToBePartial = nP(p,i,nu_hat) * nQ(p,i,1i * eta_hat) * sin(p * psi_hat);
end
