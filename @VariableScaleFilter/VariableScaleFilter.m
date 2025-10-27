classdef VariableScaleFilter
    % 可变尺度非各向同性高斯核平滑
    % 支持 SH 系数或格网输入
    % demo--------------------------     
    % a = -0.05718;  b = 1.03394;  c = 600;
    % rFunc = @(latDeg) (a * abs(latDeg).^2 + b * abs(latDeg) + c) * 1000;  % 半径(m)
    % vs = VariableScale(rFunc, 0.7);                              % sigma=0.7
    % mysf2=vs.applyTosf(mysf);
    %9----------------------------
    properties
        rFunc      % 函数句柄：lat(deg) -> radius(m)
        SigmaMat   % 2×2协方差逆矩阵
        radius_e   % 地球半径
    end
    
    methods
        %% 构造函数 -----------------------------------------------------
        function obj = VariableScaleFilter(rFunc, sigma)

            arguments
                rFunc (1,1) function_handle
                sigma (1,1) double = 1
%                 harmonic (1,1) = []
            end

            obj.rFunc    = rFunc;
            obj.SigmaMat = diag([1, sigma^2]);
            obj.radius_e = 6378136.3;      % m
        end
        
        
        %% 主接口 -------------------------------------------------------
         GqijF = applyTo(obj, Gqij);
%          [mysfnew]=applyTosf(obj,mysf);
        [mysfnew]=applyTosf(obj,mysf,recn);

        %% -------------------------------------------------------
        weight = getKernelAtOnePoint(obj, sp, lat, lon);
        Psi = getPsi(obj, sp, lat, lon);

    end
end