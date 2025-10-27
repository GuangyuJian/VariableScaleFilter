%% 静态方法：计算 Psi ------------------------------------------
function Psi = getPsi(obj, sp, lat, lon)
nLat = 180 / sp;
nLon = 360 / sp;
Psi  = zeros(nLat, nLon, 2);

colat    = pi/2 - lat;
colatPie = pi/2 - deg2rad(linspace(-90 + sp/2, 90 - sp/2, nLat));
lonPie   = deg2rad(linspace(-180 + sp/2, 180 - sp/2, nLon));

[colatGrid, lonGrid] = meshgrid(colatPie, lonPie);
[dLatGrid, dLonGrid] = meshgrid(colatPie - colat, lonPie - lon);

Psi(:,:,1) = (sin(dLonGrid/2) .* sqrt(sin(colatGrid).*sin(colat))).';
Psi(:,:,2) = (sin(dLatGrid/2)).';
end