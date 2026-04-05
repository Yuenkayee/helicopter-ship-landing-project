%% 这是计算 矩阵 Ass 的函数
%% 函数的输入包括压力分布的解的最大基频阶数 m_max，压力扰动项的径向分布的种数 n_num
%% 注意，这里必须仔细检查矩阵的头标脚标是否有误
%% 必须仔细检查矩阵的每行每列的头脚标递增顺序和递增律是否有误（20250603）

function Ass = getAss(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h)%GETACS 此处显示有关此函数的摘要
r_max = m_max;
l_max = m_max;
j_num = n_num;
k_num = n_num + 1;

Ass = [];
%% 待补充 Ass 的计算 
for r = 1:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        Ass_row = [];
        for l = 1:l_max
            for count_k = 1:k_num
                k = l + 2 * count_k - 2;
                ass = 1 / pi * psF(r,j,l,k,delta,Psi,alpha_TPP,h,chi_e);
                Ass_row = [Ass_row,ass];
            end
        end
        Ass = [Ass;Ass_row];
    end
end
end

%% 下面是三重积分计算的具体过程，需要仔细检查 20250603

function integratResult = psF(r,j,l,k,delta,Psi,alpha_TPP,h,chi_e)
psf = @(psi) nuF(r,j,l,k,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = integral(psf,0,2*pi,'ArrayValued',true);
end


function fToBeIntegrate = nuF(r,j,l,k,psi,delta,Psi,alpha_TPP,h,chi_e)
nuf = @(nu) nP(r,j,nu) * sin(r * psi) * epF(l,k,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf,0,1,'ArrayValued',true);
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