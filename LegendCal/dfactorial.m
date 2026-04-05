%% 这是计算双阶乘的函数
function y = dfactorial(n)
y = 1;
    if n < 0
        if n == -1
            y = 1;
        % else
        %     disp('limits n ≥ -1.');
        end
    elseif n == 0
        y = 1;
    else
        step = 2;
        y = prod(n:-step:1);   % 向量化累乘
    end
end
