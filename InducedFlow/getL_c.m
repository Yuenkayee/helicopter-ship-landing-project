%% 这是计算矩阵 L_s 的函数，输入包括参数系统的维度(m_max,n_num), alpha_e 是桨盘面的攻角 (disk angle of attack)
%% 经检查，矩阵的基本元素计算符合模型（Model_1989,P177），符合脚标头标增长律（Model_1989,P45），输出较为合理 20250616

function L_c = getL_c(m_max,n_num,alpha_e)
r_max = m_max;
j_num = n_num;
chi = pi / 2 - alpha_e;
Chi = tan(abs(chi / 2));
L_c = [];
% 先构造每一行的元素，然后逐个构造列元素，因此这里的循环，行循环应该在内层，列循环应该在外层
for r = 0:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        lc_row = [];
        for m = 0:m_max
            for count_n = 1:n_num
                n = m + 2 * count_n - 1;
                if r ~= 0
                    l = (r >= m) * m + (m > r) * r;
                    Lc = (Chi^(abs(m - r)) + (-1)^l * Chi^(abs(m + r)))...
                             * gamma_(m,n,r,j);
                    lc_row = [lc_row,Lc];
                else
                    Lc = Chi^m * gamma_(m,n,r,j);
                    lc_row = [lc_row,Lc];
                end
            end
        end
        L_c = [L_c;lc_row];
    end
end

end

