%% 这是计算 矩阵 Bcc 的函数
%% 函数的输入包括压力分布的解的最大基频阶数 m_max，压力扰动项的径向分布的种数 n_num
%% 注意，这里必须仔细检查矩阵的头标脚标是否有误
%% 必须仔细检查矩阵的每行每列的头脚标递增顺序和递增律是否有误（20250603）

function Bcc = getBcc(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h)%GETACS 此处显示有关此函数的摘要
r_max = m_max;
l_max = m_max;
j_num = n_num;
k_num = n_num + 1;

Bcc = [];
%% 待补充 Bcc 的计算 
for m = 0:m_max
    for count_n = 1:n_num
        n = m + 2 * count_n - 1;
        Bcc_column = [];
        for l = 0:l_max
            for count_k = 1:k_num
                k = l + 2 * count_k - 2;
                if l == 0
                    bcc = 1 / 2 / pi * psF1(k,m,n,delta,Psi,alpha_TPP,h,chi_e);
                else
                    bcc = 1 / pi * psF2(l,k,m,n,delta,Psi,alpha_TPP,h,chi_e);
                end
                Bcc_column = [Bcc_column;bcc];
            end
        end
        Bcc = [Bcc,Bcc_column];
    end
end

end

%% 下面是三重积分计算的具体过程，需要仔细检查 20250602
%% 需要注意的是，对于桨盘沿着尾流方向在地面上的投影平面，
%% 如果该平面完全位于实际地面上，那么 psi 和 nu 的积分边界就分别是
%% [0 2*pi] 和 [0 1]，
%% 如果部分位于实际地面，那么需要重新计算积分边界 20250604
%% （这种情景具体见论文 Model_1999 p108）

function IntegrateResult = psF1(k,m,n,delta,Psi,alpha_TPP,h,chi_e)
psf1 = @(psi_hat) nuF1(k,m,n,psi_hat,delta,Psi,alpha_TPP,h,chi_e);
IntegrateResult = integral(psf1,0,2 * pi,'ArrayValued',true);
end

function IntegrateResult = psF2(l,k,m,n,delta,Psi,alpha_TPP,h,chi_e)
psf2 = @(psi_hat) nuF2(l,k,m,n,psi_hat,delta,Psi,alpha_TPP,h,chi_e);
IntegrateResult = integral(psf2,0,2 * pi,'ArrayValued',true);
end

function fToBeIntegrate = nuF1(k,m,n,psi_hat,delta,Psi,alpha_TPP,h,chi_e)
nuf1 = @(nu_hat) f1(k,m,n,nu_hat,psi_hat,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf1,0,1,'ArrayValued',true);
end

function fToBeIntegrate = nuF2(l,k,m,n,psi_hat,delta,Psi,alpha_TPP,h,chi_e)
nuf2 = @(nu_hat) f2(l,k,m,n,nu_hat,psi_hat,delta,Psi,alpha_TPP,h,chi_e);
fToBeIntegrate = integral(nuf2,0,1,'ArrayValued',true);
end

function fToBeIntegrate = f1(k,m,n,nu_hat,psi_hat,delta,Psi,alpha_TPP,h,chi_e)
fToBeIntegrate = nP(0,k,nu_hat) * f(m,n,nu_hat,0,psi_hat,delta,Psi,alpha_TPP,h,chi_e);
end

function fToBeIntegrate = f2(l,k,m,n,nu_hat,psi_hat,delta,Psi,alpha_TPP,h,chi_e)
fToBeIntegrate = nP(l,k,nu_hat) * cos(l * psi_hat) * f(m,n,nu_hat,0,psi_hat,delta,Psi,alpha_TPP,h,chi_e);
end

function fToBeValued = f(m,n,nu_hat,eta_hat,psi_hat,delta,Psi,alpha_TPP,h,chi_e)
[nu,eta,psi] = EG2EB(nu_hat,eta_hat,psi_hat,delta,Psi,alpha_TPP,h,chi_e);
fToBeValued = nP(m,n,nu) * nQ(m,n,1i * eta) * cos(m * psi);
end