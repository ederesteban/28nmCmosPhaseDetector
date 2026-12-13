clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data = readmatrix(mfilename + ".csv", 'NumHeaderLines', 1);
x1 = data(:, 1); % DNr (999 muestras)
x2 = data(:, 3); % DNf (999 muestras)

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
s.cx{1} = linspace(edges(1), edges(end), 400);
s.cx{2} = s.x{1};
s.cy{1} = (numel(x1) * binWidth) * (1 / (sigma1 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{1} - mu1) / sigma1).^2);
s.cy{2} = (numel(x2) * binWidth) * (1 / (sigma2 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{2} - mu2) / sigma2).^2);

figure; hold on
plotEditionHisto(s)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  

x1 = 0.9-data(:, 5); % DNr (999 muestras)
x2 = 0.9-data(:, 7); % DNf (999 muestras)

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
s.cx{1} = linspace(edges(1), edges(end), 400);
s.cx{2} = s.cx{1};
s.cy{1} = (numel(x1) * binWidth) * (1 / (sigma1 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{1} - mu1) / sigma1).^2);
s.cy{2} = (numel(x2) * binWidth) * (1 / (sigma2 * sqrt(2*pi))) .* exp(-0.5 * ((s.cx{2} - mu2) / sigma2).^2);


s.xtitle="$\overline{UP}$ Pulse Amplitude, $V_{\overline{UP}}$ (V)";
s.text=["$\mu_f=0.59 V$","$\sigma _f = 14mV$","$\mu_r=0.58 V$","$\sigma _r = 13.7mV$"];
s.legend=["$UP_f$" "$UP_r$"];
s.fileName='mc_UPDN_pk2';
s.latexFile=0;

figure; hold on
plotEditionHisto(s)

