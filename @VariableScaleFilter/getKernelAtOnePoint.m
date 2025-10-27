%% 计算单点权重核 ----------------------------------------------
function weight = getKernelAtOnePoint(obj, sp, lat, lon)
% sp : 格网间隔(deg)
% lat, lon : 目标点(rad)
Psi = obj.getPsi(sp, lat, lon);
rLat = obj.rFunc(rad2deg(lat));      % 半径(m)
alpha0 = rLat / obj.radius_e;
a = log(2) / (1 - cos(alpha0));

% PsiT * Sigma^-1 * Psi
%             SigmaInv = inv(obj.SigmaMat);               % 2×2
SigmaInv = inv(obj.SigmaMat);     % 2×2

% 先把 Psi reshape 成 (ny*nx) × 2 的二维矩阵
Psi2D = reshape(Psi, [], 2);
PsiInv = Psi2D * SigmaInv;        % (ny*nx) × 2
PsiInv = reshape(PsiInv, size(Psi));  % 还原成 ny×nx×2

% 最后点乘并求和
PsiT_SigmaI_Psi = squeeze(sum(PsiInv .* Psi, 3));

weight = a * exp(-a * (2 * PsiT_SigmaI_Psi)) ...
    / ((1 - exp(-2*a)) * 2*pi * sqrt(det(obj.SigmaMat)));
end