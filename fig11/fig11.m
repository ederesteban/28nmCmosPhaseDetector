clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data=readmatrix(mfilename + ".csv");

idx = data(:,1) >= 643.5e-12;
s.x{1}=data(idx,1);
s.y{1}=data(idx,2);
idx = data(:,3) >= 643.5e-12;
s.x{2}=data(idx,3);
s.y{2}=data(idx,4);

tiledlayout(2,1,'TileSpacing','compact','Padding','compact')

ax2 = nexttile; %subplot(2,1,2)
plotEdition(s);

idx = data(:,5) >= 643.5e-12;
s.x{1}=data(idx,5);
s.y{1}=data(idx,6);
s.x(2)=[];
s.y(2)=[];

s.ytitle="Current ($\mu A$)";
s.ylim=0;
s.yTicks.Values=[0:25:100]*1e-6;
s.yTicks.Labels=[0,"",50,"",100];

s.xtitle='Time (ns)';
s.xlim=[0 22.5e-9];
s.xTicks.Values=1e-9*[0:5:35] + 643.5e-12;
s.xTicks.Labels=[0:5:35];
s.fileName=mfilename;
s.latexFile=0;
s = rmfield(s, 'legend');

ax1 = nexttile; %subplot(2,1,1)
plotEdition(s);

