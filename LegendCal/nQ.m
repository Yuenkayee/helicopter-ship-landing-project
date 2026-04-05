%% 这是未经过归一化的第二类连带勒让德函数，计算的是归一化的 Q_n .^m(v)的值，
%% 其中 n >= m，并且 m = 0, v = 1i  .* eta
%% 目前仅有 m = 0,1,2 可以计算并且通过了测试（20250514）

function nq = nQ(m,n,v)
nq = Q(m,n,v)  ./ Q_0(m,n);
end

function q = Q(m,n,v)
    if (m == 0 && n == 0)
        q = - 1i  .* atan(1  ./ (v  ./ 1i));
    elseif (m == 0 && n == 1)
        q = - 1 + (v  ./ 1i)  .* atan(1  ./ (v  ./ 1i));
    elseif (m == 1 && n == 0)
        q = 1i  ./ ((v  ./ 1i) .^2  .* (1  ./ (v  ./ 1i) .^2 + 1));
        q = (1 + (v  ./ 1i) .^2) .^(m  ./ 2)  .* q;
    elseif (m == 1 && n == 1)
        q = atan(1  ./ (v  ./ 1i)) - 1  ./ ((v  ./ 1i)  .*(1  ./ (v  ./ 1i) .^2 + 1));
        q = (1 + (v  ./ 1i) .^2) .^(m  ./ 2)  .* q;
    elseif (m == 2 && n == 0)
        q = 2  ./ (v .^3  .*(1  ./ v .^2 - 1)) - 2 ./(v .^5  .* (1  ./ v .^2 - 1) .^2);
        q = (1 + (v  ./ 1i) .^2) .^(m  ./ 2)  .* q;
    elseif (m == 2 && n == 1)
        q = -2  ./ (v .^4  .* (1  ./ v .^2 - 1) .^2);
        q = (1 + (v  ./ 1i) .^2) .^(m  ./ 2)  .* q;
    elseif (m == 2 && n == 2)
        q = atan(1i ./v) .*3i - 3 ./(v .*(1 ./v .^2 - 1)) - 1 ./(v .^3 .*(1 ./v .^2 - 1)) - 3 ./(v .^3 .*(1 ./v .^2 - 1) .^2) + 1 ./(v .^5 .*(1 ./v .^2 - 1) .^2);
        q = (1 + (v  ./ 1i) .^2) .^(m  ./ 2)  .* q;
    else
        q = (2  .* n - 1)  ./ (n - m)  .* v  .*...
            Q(m,n - 1,v) - (n - 1 + m)  ./ (n - m)  .* Q(m,n - 2,v);
    end
end

function q0 = Q_0(m,n)
if mod(m+n,2) == 0
    q0 = - pi  ./ 2  .* 1i .^(n + 1)  .* dfactorial(m + n - 1)  ./ dfactorial(n - m);
else
    q0 = 1i .^(n + 1)  .* dfactorial(m + n - 1)  ./ dfactorial(n - m);
end
end