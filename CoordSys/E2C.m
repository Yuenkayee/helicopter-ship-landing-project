%% 这是将椭圆坐标系转换成笛卡尔坐标系的公式

function [x,y,z] = E2C(nu,eta,psi)
x = - sqrt(1 - nu  .* nu)  .* sqrt(1 + eta  .* eta)  .* cos(psi);
y = sqrt(1 - nu  .* nu)  .* sqrt(1 + eta  .* eta)  .* sin(psi);
z = - nu  .* eta;
end