%% 这是计算矩阵 L_s 的函数，输入包括参数系统的维度(m,n)以及桨尖平面的自由来流的入流角 alpha
%% 经检查，矩阵的基本元素计算符合模型（Model_1989,P178），符合脚标头标增长律（Model_1989,P45），输出较为合理 20250616

function L_s = getL_s(m_max,n_num,alpha_e)
r_max = m_max;
j_num = n_num;
chi = pi / 2 - alpha_e;
Chi = tan(chi / 2);
L_s = [];
% 先构造每一行的元素，然后逐个构造列元素，因此这里的循环，行循环应该在内层，列循环应该在外层
for r = 1:r_max
    for count_j = 1:j_num
        j = r + 2 * count_j - 1;
        ls_row = [];
        for m = 1:m_max
            for count_n = 1:n_num
                n = m + 2 * count_n - 1;
                l = (r >= m) * m + (m > r) * r;
                ls = (Chi^(abs(m - r)) - (-1)^l * Chi^(abs(m + r)))...
                         * gamma_(m,n,r,j);
                ls_row = [ls_row,ls];
            end
        end
        L_s = [L_s;ls_row];
    end
end
end
