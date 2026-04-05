% 这是测试勒让德函数的相关模型的文件
clear;
clc;
n = 15;
m = 2;
v = 1i * .4;
% rhomn = sqrt(1 / (2 * n + 1) * factorial(m + n) / factorial(n - m));
% disp('rho(m,n) 的值是');
% disp(rhomn);
% disp('nP_n^m(v) 的值是');
% disp(nP(m,n,v));

disp('第二类连带勒让得函数函数计算归一化的结果为：');
disp(nQ(m,n,v));