%% 这是计算 矩阵 Csc 的函数
%% 函数的输入包括压力分布的解的最大基频阶数 m_max，压力扰动项的径向分布的种数 n_num
%% 注意，这里必须仔细检查矩阵的头标脚标是否有误
%% 必须仔细检查矩阵的每行每列的头脚标递增顺序和递增律是否有误（20250603）

function Csc = getCsc(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h)%GETACS 此处显示有关此函数的摘要
r_max = m_max;
l_max = m_max;
j_num = n_num;
k_num = n_num + 1;


Csc = [];
%% Csc 的计算 
for r = 1:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        Csc_row = [];
        for p = 0:p_max
            for count_i = 1:i_num
                i = p + 2 * count_i - 1;
                csc = 1 / pi * psF(r,j,p,i,delta,Psi,alpha_TPP,h,chi_e);
                Csc_row = [Csc_row,csc];
            end
        end
        Csc = [Csc;Csc_row];
    end
end
end

%% 下面是三重积分计算的具体过程，需要仔细检查 20250603

function integratResult = psF(r,j,p,i,delta,Psi,alpha_TPP,h,chi_e)
psf = @(psi) nuF(r,j,p,i,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = integral(psf,0,2*pi,'ArrayValued',true);
end


function fToBeIntegrate = nuF(r,j,p,i,psi,delta,Psi,alpha_TPP,h,chi_e)
nuf = @(nu) nP(r,j,nu) * sin(r * psi) * epF(p,i,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf,0,1,'ArrayValued',true);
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