%% 这是地效矩阵 [A]，[C] 的各个元素计算的关键函数，具体模型见 Model_1999 P140
%% 具体计算方法见 Model_1999 P68
%% 该函数计算的是含 sine 的函数关于 z 的偏导数的值
%% 函数的输入有：
%% 三个椭圆坐标的量： nu_hat, eta_hat, psi_hat

function val = coreFunction_c(l,k,nu_hat,eta_hat,psi_hat,alpha_TPP,delta,Psi)
pz = xyz_hatOnz(alpha_TPP,Psi,delta);
[x_hat,y_hat,z_hat] = E2C(nu_hat,eta_hat,psi_hat);
jacobian = coordE_hatOnXyz_hat(x_hat,y_hat,z_hat);
vec = dcore(l,k,nu_hat,eta_hat,psi_hat);
val = pz  * jacobian  * vec;
end

function pz = xyz_hatOnz(alpha_TPP,Psi,delta)
pxpz = - sin(alpha_TPP)  .* cos(Psi)  .* cos(delta) - cos(alpha_TPP)  .* sin(delta);
pypz = sin(alpha_TPP)  .* sin(Psi);
pzpz = - sin(alpha_TPP)  .* cos(Psi)  .* sin(delta) + cos(alpha_TPP)  .* cos(delta);
pz = [pxpz,pypz,pzpz];
end

function jacobian = coordE_hatOnXyz_hat(x_hat,y_hat,z_hat)
%% 首先确定 sgn_z 的符号问题
if z_hat ~= 0
    sgn_z = sign(z_hat);
else
    sgn_z = 1;
end

S = x_hat  .* x_hat + y_hat  .* y_hat + z_hat  .* z_hat;
pnpx = x_hat  .* sgn_z  ./ sqrt(2  .* ((1 - S)  .*(1 - S) + 4  .* z_hat  .* z_hat))...
        .* sqrt((1 - S) + sqrt((1 - S)  .* (1 - S) + 4  .* z_hat  .* z_hat));
pnpy = y_hat  .* sgn_z  ./ sqrt(2  .* ((1 - S)  .*(1 - S) + 4  .* z_hat  .* z_hat))...
        .* sqrt((1 - S) + sqrt((1 - S)  .* (1 - S) + 4  .* z_hat  .* z_hat));
pnpz = z_hat  .* sgn_z  ./ sqrt(2  .* ((1 - S)  .*(1 - S) + 4  .* z_hat  .* z_hat))...
        .* (sqrt((1 - S) + sqrt((1 - S)  .* (1 - S) + 4  .* z_hat  .* z_hat))...
       - 2  ./ sqrt((1 - S) + sqrt((1 - S)  .* (1 - S) + 4  .* z_hat  .* z_hat)));

[nu_hat,~,~] = C2E(x_hat, y_hat, z_hat);

pepx = z_hat  ./ nu_hat  ./ nu_hat  .* pnpx;
pepy = z_hat  ./ nu_hat  ./ nu_hat  .* pnpy;
pepz = z_hat  ./ nu_hat  ./ nu_hat  .* pnpz - 1  ./ nu_hat;

pppx = y_hat  ./ (x_hat  .* x_hat + y_hat  .* y_hat);
pppy = - x_hat  ./ (x_hat  .* x_hat + y_hat  .* y_hat);
pppz = 0;
jacobian = [pnpx,pepx,pppx;
            pnpy,pepy,pppy;
            pnpz,pepz,pppz];
end

function d = dpdn(l,k,nu_hat)
d = 1  ./ (1 - nu_hat  .* nu_hat)  .* (sqrt(l  .* l + k  .* k)  .* (2  .* k + 1)  ./ (2  .* k - 1)...
     .* nP(l,k - 1,nu_hat) - k  .* nu_hat  .* nP(l,k,nu_hat));
end

function d = dqde(l,k,eta_hat)
d = 1  ./ (1 + eta_hat  .* eta_hat)  .* ((l - k - 1)  .* 1i  .* Q_0(l,k + 1)  ./ Q_0(l,k)...
     .* nQ(l,k + 1,1i  .* eta_hat) - (k + 1)  .* eta_hat  .* nQ(l,k,1i  .* eta_hat));
end

function vec = dcore(l,k,nu_hat,eta_hat,psi_hat)
vec = [dpdn(l,k,nu_hat)  .* nQ(l,k,1i  .* eta_hat)  .* cos(l  .* psi_hat);
       nP(l,k,nu_hat)  .* dqde(l,k,eta_hat)  .* cos(l  .* psi_hat);
       - l  .* nP(l,k,nu_hat)  .* nQ(l,k,1i  .* eta_hat)  .* sin(l  .* psi_hat)];
end

function q0 = Q_0(m,n)
if mod(m+n,2) == 0
    q0 = - pi  ./ 2  .* 1i .^(n + 1)  .* dfactorial(m + n - 1)  ./ dfactorial(n - m);
else
    q0 = 1i .^(n + 1)  .* dfactorial(m + n - 1)  ./ dfactorial(n - m);
end
end