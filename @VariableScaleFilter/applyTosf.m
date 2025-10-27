function [mysfnew] = applyTosf(obj, mysf, recn)
%
% 应用变换操作到球面函数，支持递归应用
%
%----------------------------------------------------------------------------
% In   :
%   obj     - 变换对象，包含applyTo方法
%   mysf    - 输入的球面函数对象（在球面上的函数） @sol_sf
%   recn    - 递归应用次数 (可选，默认为1)
%
% Out  :
%   mysfnew - 变换后的新球面函数对象
%
%----------------------------------------------------------------------------

% Authors: Karl Jian (K.J)
% address: Sun Yat-sen University   (SYSU)
% email: jiangy336@mail2.sysu.edu.cn
% supervisor: Prof. Min Zhong
%----------------------------------------------------------------------------
% test file: test_
%----------------------------------------------------------------------------

% 设置默认递归次数为1（当输入参数少于3个时）
if nargin == 2
    recn = 1;
end

% 创建原始球面函数对象的副本作为初始输入
myOi = mysf.copy();

% 预分配存储每次变换结果的球面函数数组
% 初始化myFi数组，确保每个元素都是球面函数对象
myFi = mysf.copy();  % 创建第一个元素
if recn > 1
    myFi(recn) = mysf.copy();  % 预分配完整数组
end

% 递归应用变换
for k = 1:recn
    % 创建当前迭代的变换结果球面函数对象
    myFi(k) = mysf.copy();
    
    % 应用变换到当前球面函数值
    % obj.applyTo方法对球面函数的数值数据进行变换
    myFi(k).value = obj.applyTo(myOi.value);
    
    % 计算残差（当前输入球面函数减去变换结果球面函数）
    % 这里重载了球面函数的减法操作
    myRi = myOi - myFi(k);
    
    % 更新下一次迭代的输入为残差球面函数
    myOi = myRi;
end

% 对所有变换结果的球面函数求和得到最终结果
% sum函数对球面函数数组进行求和操作
mysfnew = sum(myFi, 2);

end