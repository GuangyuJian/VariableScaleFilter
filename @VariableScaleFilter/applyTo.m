function GqijF = applyTo(obj, Gqij)

% 确保三维
if ndims(Gqij) == 2
    Gqij = reshape(Gqij, size(Gqij,1), size(Gqij,2), 1);
    singleFlag = true;
else
    singleFlag = false;
end

[nLat, nLon, nTime] = size(Gqij);
gridSpace = 180 / nLat;

lat = deg2rad(linspace(-90 + gridSpace/2, 90 - gridSpace/2, nLat)');
lon = deg2rad(linspace(-180 + gridSpace/2, 180 - gridSpace/2, nLon)');

theta = pi - deg2rad((1:nLat)'*gridSpace - gridSpace/2);
dSigma = (deg2rad(gridSpace))^2 .* sin(theta);

Wipq = zeros(nLat, nLat*nLon);
for i = 1:nLat
    Wipqtemp = obj.getKernelAtOnePoint(gridSpace, lat(i), lon(1));
    Wipq(i,:)=Wipqtemp(:);
end

GqijF = zeros(size(Gqij));

[nLat, nLon, nTime] = size(Gqij);
GqijF = zeros(nLat, nLon, nTime);

for t = 1:nTime
    fprintf('\rfiltering slice %d/%d', t, nTime);
    for j = 1:nLon
        Gpie = circshift(Gqij(:,:,t), [0, -(j-1)]);
        tmp=Wipq*Gpie(:);
        GqijF(:,j,t) =  tmp .* dSigma;
    end
end
fprintf('\ndone!\n');

if singleFlag
    GqijF = GqijF(:,:,1);
end

end
