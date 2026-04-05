%% 这是将笛卡尔坐标系转换成椭圆坐标系的公式

function [nu,eta,psi] = C2E(x,y,z)
S = x.^2 + y.^2 + z.^2;
% S = sign(z) * S;
if z ~= 0
    sgn_z = sign(z);
else
    sgn_z = 1;
end
nu = - 1 ./ sqrt(2) .* sgn_z .* sqrt(1 - S + sqrt((1 - S) .* (1 - S) + 4 .* z .* z));
eta = - z ./ nu;
psi = atan(- y ./ x);
end