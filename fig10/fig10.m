clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data=readmatrix(mfilename + ".csv");

datax=data(:,1:2:width(data)-1);
datay=data(:,2:2:width(data));

s.x{2}=datax(:,2);  % single edge
s.x{3}=datax(:,1);  % traditional
s.x{4}=datax(:,4);  % reference 
s.x{1}=datax(:,3);  % double edge

s.y{2}=datay(:,2);
s.y{3}=datay(:,1);
s.y{4}=datay(:,4);
s.y{1}=datay(:,3);


plotEdition(s)

axInset = axes('Position',[0.5 0.25 0.35 0.3]);
box on

s.xlim=[18 55]*1e-9;
s.xTicks.Values=[20 25 30 35 40 45 50 55]*1e-9; 
s.xTicks.Labels=["" 20 "" 30 "" 40 "" 50]; 

s.ylim=[-1.2 1.2]*1e-12;
s.yTicks.Values=(-1:0.25:1)*1e-12;
s.yTicks.Labels=[-1 "" -0.5 "" 0 "" 0.5 "" 1];

s.xLine{1}=[0 120e-9];
s.yLine{1}=1e-15*[-250 -250];
s.xLine{2}=[0 120e-9];
s.yLine{2}=1e-15*[500 500];

s.fileName=mfilename;
s.latexFile=0;

plotEdition(s)
axInset.FontSize = 12;
