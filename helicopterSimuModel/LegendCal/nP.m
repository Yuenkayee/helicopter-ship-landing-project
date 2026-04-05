
%% 这是经过归一化的第一类关连勒让德函数（计算的是归一化后的 P_n^m(nu)的值）
%% 该函数支持的最大的 m 为 8

% 该函数已经通过了测试（20250619）
% 下面注释的部分是测试代码
% function np = nP(m,n,nu)
% poly = legendre(n, nu);
% np = poly(m + 1);
% np = (-1)^m  .* np  ./ rho(m,n);
% end

%% 计算归一化的第一类关联勒让德函数的值
function np = nP(m,n,nu)
    if m > n
        np = 0;
    elseif (m == 0 && n == 0)
        np = 1;
    elseif (m == 0 && n == 1)
        np = sqrt(3)  .* nu;
    elseif (m == 1 && n == 1)
        np = - sqrt(1 - nu  .* nu);
        np = (-1)^m  .* np  ./ rho(m,n);
    elseif (m == 2 && n == 2)
        np = -3  .* (- 1 + nu  .* nu);
        np = (-1)^m  .* np  ./ rho(m,n);
    elseif (m == 3 && n == 3)
        np = - 15  .* (1 - nu  .* nu)^(3  ./ 2);
        np = (-1)^m  .* np  ./ rho(m,n);
    elseif (m == 4 && n == 4)
        np = 105  .* (1 - nu  .* nu)^2;
        np = (-1)^m  .* np  ./ rho(m,n);
    elseif (m == 5 && n == 5)
        np = - 945  .* (1 - nu  .* nu)^(5  ./ 2);
        np = (-1)^m  .* np  ./ rho(m,n);
    elseif (m == 6 && n == 6)
        np = -10395  .* (-1 + nu  .* nu)^3;
        np = (-1)^m  .* np  ./ rho(m,n);
    elseif (m == 7 && n == 7)
        np = -135135  .* (1 - nu  .* nu)^(7  ./ 2);
        np = (-1)^m  .* np  ./ rho(m,n);
    elseif (m == 8 && n == 8)
        np = 2027025  .* (-1 + nu  .* nu)^4;
        np = (-1)^m  .* np  ./ rho(m,n);
    else
        np = sqrt((2  .* n + 1)  .* (2  .* n - 1)  ./ (n  .* n - m  .* m))  .* ...
            (nu  .* nP(m, n-1, nu) - sqrt(((n - 1)  .* (n - 1) - m  .* m) ...
             ./ (4  .* (n -1)  .* (n - 1) - 1))  .* nP(m, n-2, nu));
    end
end

%% 这是计算第一类关连勒让德函数的模量的函数
function rhomn =  rho(m,n)
rhomn = sqrt(1  ./ (2  .* n + 1)  .* factorial(m + n)  ./ factorial(n - m));
end