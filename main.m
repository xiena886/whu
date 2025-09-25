clear; clc

global N dx dt xc A theta step  CFL epsilon g rho lamdas Ag C sigma m%#ok<GVMIS> 
%l2_erro1=[];Rate1=[];
% for N = [50 100]
%-------网格常量---------
N = 200;
domain = [0 1000];
dx = (domain(2) - domain(1))/N;
%x = domain(1) : dx : domain(2) ;
xc = domain(1)+ dx/2 : dx : domain(2);
step = 1;


%------非交错节点---------
uc = zeros(N,1);%平均值-水速
hc = zeros(N,1);%平均值-水深
wc = zeros(N,1);%平均值-水位
huc = zeros(N,1);%平均值-流量
Bc = zeros(N,1);%平均值-底部函数


%-------数值常量----------
t = 0;%时间
CFL = 0.2;%CFL条件数
a = ones(N,1);
a_max = ones(1,1);%最大局部传播速度
dt = CFL*dx/a_max;%时间步长

tend = 200;%终止时间
theta = 1.2;%minmod参数
epsilon = 10^-9;
g = 9.8;
rho = 0;
lamdas = 1/(1-rho);
Ag = 0.01;
C = 1000;
sigma = 10^-14;
m = 6;
A =lamdas*Ag;
%-------初值初始化---------
[uc, wc, hc, Bc, huc] = preset(uc, wc, hc, Bc, huc);


%-------开始计算-----------
while t < tend
    
dBc = slope(Bc,theta,dx);%计算底部导数
dwc = slope(wc,theta,dx);%计算水位导数
duc = slope(uc,theta,dx);%计算水速导数

%-------second-order 重构-------
[ul,ur,wl,wr,Bl,Br]=restep1(uc,wc,Bc,duc,dwc,dBc);
%-------NPP-------
[dwc,dBc]=reconstruction(wl,wr,Bl,Br,dwc,dBc);
[wl,wr,Bl,Br]=reconstructionwb(wc,Bc,dwc,dBc);
%-------SR格式-------
[wll,wrr,BB]=SR1(wl,Bl,wr,Br);
[starBl,starBr,starhl,starhr]=SR2(wl,Bl,wr,Br,wll,wrr,BB);
%-------时间步长更新-------
timeupdate
%-------计算源项-------
[sl,s,sr,F1,F2,F3]=flux(hc,starhl,starhr,starBl,starBr,Bc,ul,ur,al,ar);
%-------二阶构造-------
[hsc,husc,Bsc] = split(hc,huc,Bc);

%-------一阶解-------
[uc,hc,huc,wc,Bc]=solver1(hc,huc,sl,s,sr,F1,F2,F3,Bc);
dBc = slope(Bc,theta,dx);%计算底部导数
dwc = slope(wc,theta,dx);%计算水位导数
duc = slope(uc,theta,dx);%计算水速导数

%-------second-order 重构-------
[ul,ur,wl,wr,Bl,Br]=restep1(uc,wc,Bc,duc,dwc,dBc);
%-------NPP-------
[dwc,dBc]=reconstruction(wl,wr,Bl,Br,dwc,dBc);
[wl,wr,Bl,Br]=reconstructionwb(wc,Bc,dwc,dBc);
%-------SR格式-------
[wll,wrr,BB]=SR1(wl,Bl,wr,Br);
[starBl,starBr,starhl,starhr]=SR2(wl,Bl,wr,Br,wll,wrr,BB);
%timeupdate1
[sl,s,sr,F1,F2,F3]=flux(hc,starhl,starhr,starBl,starBr,Bc,ul,ur,al,ar);
%二阶求解

[uc,hc,huc,wc,Bc]=solver2(hc,huc,sl,s,sr,F1,F2,F3,Bc,hsc,husc,Bsc);
 if min(hc) < 0
    stop = 1;
end

%------结束计算并更新步数-----
step = step + 1;
end



% figure
% plot (xc,wc, '--bs', 'LineWidth', 1.5);
% axis([0 1000 0.74 0.86]);
% hold on;
% plot (xc,Bc,'r', 'LineWidth', 1.5);


figure
plot (xc,wc, '--b', 'LineWidth', 1.5);
%axis([0 1000 0.74 0.86]);
hold on;
plot (xc,Bc,'r', 'LineWidth', 1.5);
% 添加标签
xlabel('X', 'FontWeight', 'bold','FontSize', 16);
ylabel('h+B', 'FontWeight', 'bold','FontSize', 16);
% 设置坐标轴范围
xlim([0 1000]);
ylim([0 1.2]);
% 设置图形窗口为正方形
set(gcf, 'Position', [100 100 500 500]); % 设置图形窗口为正方形
% 添加图例
legend('w', 'B', 'Location', 'northeast', 'FontWeight', 'bold','FontSize', 16);
set(gca, 'XMinorTick', 'on'); % 开启次刻度
set(gca, 'YMinorTick', 'on'); % 开启次刻度
% 去除上边框、右边框刻度线
box off     % 取消边框
ax1 = axes('Position',get(gca,'Position'),'XAxisLocation','top',...
    'YAxisLocation','right','Color','none','XColor','k','YColor','k');  % 设置坐标区
set(ax1,'XTick', [],'YTick', []);   % 去掉xy轴刻度
hold off


figure
plot (xc,uc, '--c', 'LineWidth', 1.5);
% 设置图形窗口为正方形
set(gcf, 'Position', [100 100 500 500]); % 设置图形窗口为正方形
axis([0 1000 -3.5*10^-15 3.5*10^-15]);
% 添加标签
xlabel('X', 'FontWeight', 'bold','FontSize', 16);
ylabel('u', 'FontWeight', 'bold','FontSize', 16);
set(gca, 'XMinorTick', 'on'); % 开启次刻度
set(gca, 'YMinorTick', 'on'); % 开启次刻度
% 去除上边框、右边框刻度线
box off     % 取消边框
ax1 = axes('Position',get(gca,'Position'),'XAxisLocation','top',...
    'YAxisLocation','right','Color','none','XColor','k','YColor','k');  % 设置坐标区
set(ax1,'XTick', [],'YTick', []);   % 去掉xy轴刻度
hold off



figure
plot (xc,huc, '--m', 'LineWidth', 1.5);
axis([0 1000 -2.5*10^-15 2.5*10^-15]);
%axis([0 1000 -0.08 0.08]);
% 设置图形窗口为正方形
set(gcf, 'Position', [100 100 500 500]); % 设置图形窗口为正方形
% 添加标签
xlabel('X', 'FontWeight', 'bold','FontSize', 16);
ylabel('hu', 'FontWeight', 'bold','FontSize', 16);
set(gca, 'XMinorTick', 'on'); % 开启次刻度
set(gca, 'YMinorTick', 'on'); % 开启次刻度

% 去除上边框、右边框刻度线
box off     % 取消边框
ax1 = axes('Position',get(gca,'Position'),'XAxisLocation','top',...
    'YAxisLocation','right','Color','none','XColor','k','YColor','k');  % 设置坐标区
set(ax1,'XTick', [],'YTick', []);   % 去掉xy轴刻度
hold off

%axis([0 1000 -0.08 0.08]);