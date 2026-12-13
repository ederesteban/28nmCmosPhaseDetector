clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data=readmatrix(mfilename+".csv");

datax=data(:,1:2:47);
datay=data(:,2:2:48);

for i=1:width(datax)
    s.x{i}=datax(:,i);
    s.y{i}=-1*datay(:,i);
end

figure; hold on
plotEdition(s)

axInset = axes('Position',[0.60 0.25 0.25 0.25]);
box on

s.xlim=0; 
s.xTicks.Values=-0.5:0.25:0.5;
s.xTicks.Labels=[-1 -0.5 0 0.5 1]; 

s.ylim=0;
s.yTicks.Values=-100e-6:50e-6:100e-6; 
s.yTicks.Labels=[-100 -50  0 50 100]; 

s.fileName=mfilename;
s.latexFile=0;

plotEdition(s)
axInset.FontSize = 8;
set(gca, 'Color', 'none');  % Fondo del gráfico transparente
set(gcf, 'Color', 'none');  % Fondo de la figura transparente

%tightfig;
%export_fig(gcf, [s.fileName, '.png'], '-png', '-r600');             

%%%%%% Regresión lineal

phi = 2 * pi * datax;             % Diferencia de fase en radianes (-pi a pi)
phi_thresh = 0.005 * pi;          % Umbral de la región PAM fina (0.005*pi rad)

nCorners = width(datax);
K_outer_neg = zeros(1, nCorners);
K_inner     = zeros(1, nCorners);
K_outer_pos = zeros(1, nCorners);

for k = 1:nCorners
    xk = phi(:, k);
    yk = datay(:, k);
        
    idx_neg = xk < -phi_thresh;
    p_neg = polyfit(xk(idx_neg), yk(idx_neg), 1);
    K_outer_neg(k) = p_neg(1) * 1e6;   
        
    idx_in = abs(xk) <= phi_thresh;
    p_in = polyfit(xk(idx_in), yk(idx_in), 1);
    K_inner(k) = p_in(1) * 1e6;        % uA/rad
        
    idx_pos = xk > phi_thresh;
    p_pos = polyfit(xk(idx_pos), yk(idx_pos), 1);
    K_outer_pos(k) = p_pos(1) * 1e6;  
end

K_outer_all = [K_outer_neg, K_outer_pos];

fprintf('Ganancia en las regiones externas (|Delta_phi| > 0.005*pi rad): %.1f - %.1f uA/rad\n', min(K_outer_all), max(K_outer_all));
fprintf('Ganancia en la región interna (|Delta_phi| <= 0.005*pi rad): %.1f - %.1f uA/rad\n', min(K_inner), max(K_inner));