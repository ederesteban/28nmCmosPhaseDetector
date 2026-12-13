clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data = readmatrix("mc_dll_phie08.csv", 'NumHeaderLines', 1);

x1 = data(:, 1); % DNr (999 muestras)
x2 = data(:, 5); % DNf (999 muestras)

% 2. Definir intervalos (bins) y calcular conteos
x_min = min([x1; x2]);
x_max = max([x1; x2]);
margin = 0.05 * (x_max - x_min); % 5% de margen visual a cada lado

edges = linspace(x_min - margin, x_max + margin, 50);
binWidth = edges(2) - edges(1);
s.x{1} = (edges(1:end-1) + edges(2:end)) / 2;
s.x{2} = s.x{1};

s.y{1} = histcounts(x1, edges);
s.y{2} = histcounts(x2, edges);

% 3. Calcular media (mu) y desviación estándar (sigma) de cada serie
mu1 = mean(x1);  sigma1 = std(x1);
mu2 = mean(x2);  sigma2 = std(x2);

% 4. Evaluar las gaussianas en una malla fina y escalar a conteos (N * binWidth)
s.cx{1} = linspace(edges(1)*2, edges(end)*2, 1600);
s.cx{2} = s.cx{1};
s.cy{1} = (numel(x1) * binWidth) * (1 / (sigma1 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{1} - mu1) / sigma1).^2);
s.cy{2} = (numel(x2) * binWidth) * (1 / (sigma2 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{2} - mu2) / sigma2).^2);

figure; hold on
plotEditionHisto(s)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

x1 = data(:, 3); % DNr (999 muestras)
x2 = data(:, 7); % DNf (999 muestras)

% 2. Definir intervalos (bins) y calcular conteos
x_min = min([x1; x2]);
x_max = max([x1; x2]);
margin = 0.05 * (x_max - x_min); % 5% de margen visual a cada lado

edges = linspace(x_min - margin, x_max + margin, 50);
binWidth = edges(2) - edges(1);
s.x{1} = (edges(1:end-1) + edges(2:end)) / 2;
s.x{2} = s.x{1};

s.y{1} = histcounts(x1, edges);
s.y{2} = histcounts(x2, edges);

% 3. Calcular media (mu) y desviación estándar (sigma) de cada serie
mu1 = mean(x1);  sigma1 = std(x1);
mu2 = mean(x2);  sigma2 = std(x2);

% 4. Evaluar las gaussianas en una malla fina y escalar a conteos (N * binWidth)
s.cx{1} = linspace(edges(1)*2, edges(end)*2, 1600);
s.cx{2} = s.cx{1};
s.cy{1} = (numel(x1) * binWidth) * (1 / (sigma1 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{1} - mu1) / sigma1).^2);
s.cy{2} = (numel(x2) * binWidth) * (1 / (sigma2 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{2} - mu2) / sigma2).^2);


s.xtitle="Phase Error (fs)";
s.xlim=[-50 500]*1e-15; 
s.ylim=[-10 80];
s.xTicks.Values=(-50:50:500)*1e-15;
s.xTicks.Labels=(-50:50:500); 

s.text=["$\mu_f=206fs$","$\sigma _f =72fs$","$\mu_r=207fs$","$\sigma _r = 71fs$"];
s.xText=[400 400 25 25]*1e-15; %repelem(0.1*Tck,7);
s.yText=[40 30 40 30]; %[0 -1 -2 -3 -4 -5 -6]-0.3;

s.fileName='15b';

figure; hold on
plotEditionHisto(s)