%% 这是计算 矩阵 ACC 的函数
%% 函数的输入包括压力分布的解的最大基频阶数 m_max，压力扰动项的径向分布的种数 n_num
%% 注意，这里必须仔细检查矩阵的头标脚标是否有误
%% 必须仔细检查矩阵的每行每列的头脚标递增顺序和递增律是否有误（20250603）

function Acc = getAcc(m_max,n_num,delta,Psi,alpha_TPP,chi_e,h)
r_max = m_max;
l_max = m_max;
j_num = n_num;
k_num = n_num;

% 这里先整理 r,j,l,k 的递增顺序，再整理递增律 20250602
% 需要补充换行逻辑 20250602
Acc = [];
for r = 0:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        Acc_row = [];
        for l = 0:l_max
            for count_k = 1:k_num
                k = l + 2 * count_k - 2;
                if r == 0
                    acc = F1(j,l,k,delta,Psi,alpha_TPP,h,chi_e);
                    Acc_row = [Acc_row,acc];
                else
                    acc = F2(r,j,l,k,delta,Psi,alpha_TPP,h,chi_e);
                    Acc_row = [Acc_row,acc];
                end
            end
        end
        Acc = [Acc;Acc_row];
    end
end
end

%% 下面是三重积分计算的具体过程，需要仔细检查 20250602

function integratResult = F1(j,l,k,delta,Psi,alpha_TPP,h,chi_e)
f1 = @(epsilon,nu,psi) f(0,j,l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = 1 ./ 2 ./ pi .* integral3(f1,0,1e1,1e-2,1,0,2 .* pi,'Method','iterated','RelTol',1e-2,'AbsTol',1e-2);
end

function integratResult = F2(r,j,l,k,delta,Psi,alpha_TPP,h,chi_e)
f2 = @(epsilon,nu,psi) f(r,j,l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e);
integratResult = 1 ./ pi .* integral3(f2,0,1e3,1e-2,1,0,2 .* pi,'Method','iterated','RelTol',1e-5,'AbsTol',1e-5);
end

function fToBePartial = f(r,j,l,k,epsilon,nu,psi,delta,Psi,alpha_TPP,h,chi_e)
eta = epsilon  .* cos(chi_e)  ./ nu; % 这里 nu 和 chi_e 的转化关系公式待检查 20250603
[nu_hat,eta_hat,psi_hat] = EB2EG(nu,eta,psi,delta,Psi,alpha_TPP,h,chi_e);
fToBePartial = nP(r,j,nu)  .* cos(r  .* psi)  .* ...
               coreFunction_c(l,k,nu_hat,eta_hat,psi_hat,alpha_TPP,delta,Psi);
end