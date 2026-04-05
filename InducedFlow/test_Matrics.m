%% 这是测试代码内容的文件，主要测试的范围是InducedFlow 的诸多函数和代码块
clc;clear;

%% 下面给各参数赋值
m_max = 1;
n_num = 2;

r_max = m_max;
l_max = m_max;
p_max = m_max;

j_num = n_num;
k_num = n_num + 1;
i_num = n_num + 1;

% %% 下面测试系数矩阵 A 的头标脚标的递增律和构造律
% %% Acc 的计算
% Acc = [];
% for r = 0:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Acc_row = [];
%         for l = 0:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 acc = 1000 * r + 100 * l + 10 * j + k;
%                 Acc_row = [Acc_row,acc];
%             end
%         end
%         Acc = [Acc;Acc_row];
%     end
% end
% disp('Acc 的头脚标');
% disp(Acc);
% 
% 
% %% Acs 的计算 
% Acs = [];
% for r = 0:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Acs_row = [];
%         for l = 1:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 acs = 1000 * r + 100 * l + 10 * j + k;
%                 Acs_row = [Acs_row,acs];
%             end
%         end
%         Acs = [Acs;Acs_row];
%     end
% end
% disp('Acs 的头脚标');
% disp(Acs);
% 
% 
% %% Asc 的计算 
% Asc = [];
% for r = 1:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Asc_row = [];
%         for l = 0:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 asc = 1000 * r + 100 * l + 10 * j + k;
%                 Asc_row = [Asc_row,asc];
%             end
%         end
%         Asc = [Asc;Asc_row];
%     end
% end
% disp('Asc 的头脚标');
% disp(Asc);
% 
% %% Ass 的计算
% Ass = [];
% for r = 1:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Ass_row = [];
%         for l = 1:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 ass = 1000 * r + 100 * l + 10 * j + k;
%                 Ass_row = [Ass_row,ass];
%             end
%         end
%         Ass = [Ass;Ass_row];
%     end
% end
% disp('Ass 的头脚标');
% disp(Ass);
% % disp('下面是矩阵 A 的具体内容');
% % disp([Acc,Acs;Asc,Ass]);
% 
% %% Bcc 的计算
% Bcc = [];
% for m = 0:m_max
%     for count_n = 1:n_num
%         n = m + 2 * count_n - 1;
%         Bcc_column = [];
%         for l = 0:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 bcc = 1000 * l + 100 * m + 10 * k + n;
%                 Bcc_column = [Bcc_column;bcc];
%             end
%         end
%         Bcc = [Bcc,Bcc_column];
%     end
% end
% disp('Bcc 的头脚标');
% disp(Bcc);
% 
% 
% %% Bcs 的计算
% Bcs = [];
% for m = 1:m_max
%     for count_n = 1:n_num
%         n = m + 2 * count_n - 1;
%         Bcs_column = [];
%         for l = 0:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 bcs = 1000 * l + 100 * m + 10 * k + n;
%                 Bcs_column = [Bcs_column;bcs];
%             end
%         end
%         Bcs = [Bcs,Bcs_column];
%     end
% end
% disp('Bcs 的头脚标');
% disp(Bcs);
% 
% %% Bcs 的计算
% Bsc = [];
% for m = 0:m_max
%     for count_n = 1:n_num
%         n = m + 2 * count_n - 1;
%         Bsc_column = [];
%         for l = 1:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 bsc = 1000 * l + 100 * m + 10 * k + n;
%                 Bsc_column = [Bsc_column;bsc];
%             end
%         end
%         Bsc = [Bsc,Bsc_column];
%     end
% end
% disp('Bsc 的头脚标');
% disp(Bsc);
% 
% %% Bss 的计算
% Bss = [];
% for m = 1:m_max
%     for count_n = 1:n_num
%         n = m + 2 * count_n - 1;
%         Bss_column = [];
%         for l = 1:l_max
%             for count_k = 1:k_num
%                 k = l + 2 * count_k - 2;
%                 bss = 1000 * l + 100 * m + 10 * k + n;
%                 Bss_column = [Bss_column;bss];
%             end
%         end
%         Bss = [Bss,Bss_column];
%     end
% end
% disp('Bss 的头脚标');
% disp(Bss);
% 
% %% Ccc 的计算
% Ccc = [];
% for r = 0:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Ccc_row = [];
%         for p = 0:p_max
%             for count_i = 1:i_num
%                 i = p + 2 * count_i - 1;
%                 ccc = 1000 * r + 100 * p + 10 * j + i;
%                 Ccc_row = [Ccc_row,ccc];
%             end
%         end
%         Ccc = [Ccc;Ccc_row];
%     end
% end
% disp('Ccc 的头脚标');
% disp(Ccc);
% 
% %% Ccs 的计算
% Ccs = [];
% for r = 0:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Ccs_row = [];
%         for p = 1:p_max
%             for count_i = 1:i_num
%                 i = p + 2 * count_i - 1;
%                 ccs = 1000 * r + 100 * p + 10 * j + i;
%                 Ccs_row = [Ccs_row,ccs];
%             end
%         end
%         Ccs = [Ccs;Ccs_row];
%     end
% end
% disp('Ccs 的头脚标');
% disp(Ccs);
% 
% %% Csc 的计算
% Csc = [];
% for r = 1:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Csc_row = [];
%         for p = 0:p_max
%             for count_i = 1:i_num
%                 i = p + 2 * count_i - 1;
%                 csc = 1000 * r + 100 * p + 10 * j + i;
%                 Csc_row = [Csc_row,csc];
%             end
%         end
%         Csc = [Csc;Csc_row];
%     end
% end
% disp('Csc 的头脚标');
% disp(Csc);
% 
% %% Css 的计算
% Css = [];
% for r = 1:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         Css_row = [];
%         for p = 1:p_max
%             for count_i = 1:i_num
%                 i = p + 2 * count_i - 1;
%                 css = 1000 * r + 100 * p + 10 * j + i;
%                 Css_row = [Css_row,css];
%             end
%         end
%         Css = [Css;Css_row];
%     end
% end
% disp('Css 的头脚标');
% disp(Css);
% 
% %% gamma_s 的计算
% Gam_s = [];
% for p = 1:p_max
%     for count_i = 1:i_num
%         i = p + 2 * count_i - 1;
%         gam_s = 10 * p + i;
%         Gam_s = [Gam_s;gam_s];
%     end
% end
% disp('Gamma_s 的头脚标');
% disp(Gam_s);
% 
% %% gamma_c 的计算
% Gam_c = [];
% for p = 0:p_max
%     for count_i = 1:i_num
%         i = p + 2 * count_i - 1;
%         gam_c = 10 * p + i;
%         Gam_c = [Gam_c;gam_c];
%     end
% end
% disp('Gamma_c 的头脚标');
% disp(Gam_c);
% 
% 
% %% L_c 的计算
% m_max = 2;
% n_num = 3;
% r_max = m_max;
% j_num = n_num;
% 
% L_c = [];
% for r = 0:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         lc_row = [];
%         for m = 0:m_max
%             for count_n = 1:n_num
%                 n = m + 2 * count_n - 1;
%                 lc = r * 1000 + m * 100 + j * 10 + n;
%                 lc_row = [lc_row,lc];
%             end
%         end
%         L_c = [L_c;lc_row];
%     end
% end
% disp('L_c 的头脚标');
% disp(L_c);
% 
% %% L_s 的计算
% m_max = 2;
% n_num = 3;
% r_max = m_max;
% j_num = n_num;
% 
% L_s = [];
% for r = 1:r_max
%     for count_j = 1:j_num
%         j = r + 2 * count_j - 1;
%         ls_row = [];
%         for m = 1:m_max
%             for count_n = 1:n_num
%                 n = m + 2 * count_n - 1;
%                 ls = r * 1000 + m * 100 + j * 10 + n;
%                 ls_row = [ls_row,ls];
%             end
%         end
%         L_s = [L_s;ls_row];
%     end
% end
% disp('L_s 的头脚标');
% disp(L_s);
% 
% %% tau_c 的计算
% tau_c = [];
% for m = 0:m_max
%     for count_n = 1:n_num
%         n = m + 2 * count_n - 1;
%         tau = m * 10 + n;
%         tau_c = [tau_c;tau];
%     end
% end
% disp('tau_c 的头脚标');
% disp(tau_c);
% 
% %% tau_s 的计算
% tau_s = [];
% for m = 1:m_max
%     for count_n = 1:n_num
%         n = m + 2 * count_n - 1;
%         tau = m * 10 + n;
%         tau_s = [tau_s;tau];
%     end
% end
% disp('tau_s 的头脚标');
% disp(tau_s);

disp(getM_c(m_max,n_num));
disp(getM_s(m_max,n_num));
alpha_e = .1;
disp(getL_c(m_max,n_num,alpha_e));
disp(getL_s(m_max,n_num,alpha_e));