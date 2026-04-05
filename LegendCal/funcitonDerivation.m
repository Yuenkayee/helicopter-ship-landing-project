clear;
clc;
syms eta pi_sym v;
pi_sym = sym(pi);
assume(eta,'real');

Q_0_0 = - 1i * atan(1 / eta);
Q_0_1 = - 1 + eta * atan(1 / eta);
Q_0_2 = 3 / 2 * 1i * eta * Q_0_1 - 1 / 2 * Q_0_0;


Q_2_0 = diff(Q_0_0,2,eta);
Q_2_1 = diff(Q_0_1,2,eta);
Q_2_2 = diff(Q_0_2,2,eta);

Q_2_0 = subs(Q_2_0,eta,v / 1i);
Q_2_1 = subs(Q_2_1,eta,v / 1i);
Q_2_2 = subs(Q_2_2,eta,v / 1i);

disp(Q_2_0);
disp(Q_2_1);
disp(Q_2_2);