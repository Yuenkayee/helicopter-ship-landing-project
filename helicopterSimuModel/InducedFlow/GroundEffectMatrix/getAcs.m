%% 这是计算 矩阵 Acs 的函数
%% 函数的输入包括压力分布的解的最大基频阶数 m_max，压力扰动项的径向分布的种数 n_num
%% 注意，这里必须仔细检查矩阵的头标脚标是否有误
%% 必须仔细检查矩阵的每行每列的头脚标递增顺序和递增律是否有误（20250603）

function Acs = getAcs(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h)%GETACS 此处显示有关此函数的摘要
r_max = m_max;
l_max = m_max;
j_num = n_num;
k_num = n_num + 1;


Acs = [];
%% Acs 的具体构造 
for r = 0:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        Acs_row = [];
        for l = 1:l_max
            for count_k = 1:k_num
                k = l + 2 * count_k - 2;
                if r == 0
                    acs = 1 / 2 / pi * psF1(j,l,k,delta,Psi,alpha_TPP,h,chi_e);
                    Acs_row = [Acs_row,acs];
                else
                    acs = 1 / pi * psF2(r,j,l,k,delta,Psi,alpha_TPP,h,chi_e);
                    Acs_row = [Acs_row,acs];
                end
            end
        end
        Acs = [Acs;Acs_row];
    end
end
end


%% 下面是三重积分计算的具体过程，需要仔细检查 20250602

function integratResult = psF1(j,l,k,delta,Psi,alpha_TPP,h,chi_e)
psf1 = @(psi) nuF1(j,l,k,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = integral(psf1,0,2*pi,'ArrayValued',true);
end

function integratResult = psF2(r,j,l,k,delta,Psi,alpha_TPP,h,chi_e)
psf2 = @(psi) nuF2(r,j,l,k,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = integral(psf2,0,2*pi,'ArrayValued',true);
end

function fToBeIntegrate = nuF1(j,l,k,psi,delta,Psi,alpha_TPP,h,chi_e)
nuf1 = @(nu) nP(0,j,nu) * epF(l,k,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf1,0,1,'ArrayValued',true);
end

function fToBeIntegrate = nuF2(r,j,l,k,psi,delta,Psi,alpha_TPP,h,chi_e)
nuf2 = @(nu) nP(r,j,nu) * cos(r * psi) * epF(l,k,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf2,0,1,'ArrayValued',true);
end


function fToBeIntegrate = epF(l,k,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
epf = @(epsilon) pzF(l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(epf,0,Inf,'ArrayValued',true);
end

function fToBeIntegrate = pzF(l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
pzf = @(epsilon,nu,psi) f(l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = partialOnz(pzf,epsilon,nu,psi,chi_e);
end

function fToBePartial = f(l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
eta = epsilon * cos(chi_e) / nu; % 这里 nu 和 chi_e 的转化关系公式待检查 20250603
[nu_hat,eta_hat,psi_hat] = EB2EG(nu,eta,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBePartial = nP(l,k,nu_hat) * nQ(l,k,1i * eta_hat) * sin(l * psi_hat);
end
