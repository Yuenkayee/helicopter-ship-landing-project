%% 这是直升机系统的单步测试
t = 0;
inputs = [0.15; 0; 0];
states = zeros(29,1);
beta_0cs = zeros(3,1);
dstates = sysHelicopter(t,inputs,states,beta_0cs);
disp(dstates);