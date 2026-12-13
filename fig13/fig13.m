clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data=readmatrix(mfilename + ".csv");

datax=data(1:2:end,1:2:width(data));
datay=data(1:2:end,2:2:width(data));

s.x{1}=datax(:,1);
s.y{1}=datay(:,1);
s.x{2}=datax(:,3);
s.y{2}=datay(:,3);
s.x{3}=datax(:,2);
s.y{3}=datay(:,2);
s.x{4}=datax(:,4);
s.y{4}=datay(:,4);

figure; hold on
plotEdition(s)


s.x{1}=1.25e9;
s.x{2}=1.25e9;
s.x{3}=1.25e9;
s.x{4}=1.25e9;

s.y{1}=-117.689;
s.y{2}=1.25e9;
s.y{3}=-139.136;
s.y{4}=-145.53;

s.text=["-140 dBA" "" "-118 dBA" "-145 dBA"];
s.yText=[-140 0 -118 -145]-2;
s.xText=[0.6 0.6 0.6 0.6]*1e9;

s.mark=1;

plotEdition(s)

s.x{1}=2.5e9;
s.x{2}=2.5e9;
s.x{3}=2.5e9;
s.x{4}=2.5e9;

s.y{1}=-114.808;
s.y{2}=-127.469;
s.y{3}=-132.418;
s.y{4}=-151.986;

s.mark=1;

s.text=["-132 dBA" "-127 dBA" "-115 dBA" "-152 dBA"];
s.yText=[-132 -127 -115 -152]-2;
s.xText=([3 3 3 3]+0.15)*1e9;
%s.ytitle='$I_{\mathrm{avg}}\,(\mu\mathrm{A})$';
s.ytitle='$|I_{CP}|$ (dBA)';
s.latexFile=0;
s.fileName=mfilename;

plotEdition(s)
