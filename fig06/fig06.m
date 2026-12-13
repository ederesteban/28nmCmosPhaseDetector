clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data = readmatrix(mfilename+".csv");

datax = data(:,1:2:end);
datay = data(:,2:2:end);
datax1=datax(:,[1 4 3 5 2 6 12 15 14 16 13 17 23 26 25 27 24 28 34 37 36 38 35 39]);
datay1=datay(:,[1 4 3 5 2 6 12 15 14 16 13 17 23 26 25 27 24 28 34 37 36 38 35 39]);
datax2=datax(:,[1 9 8 10 7 11 12 20 19 21 18 22 23 31 30 32 29 33 34 42 41 43 40 44]);
datay2=datay(:,[1 9 8 10 7 11 12 20 19 21 18 22 23 31 30 32 29 33 34 42 41 43 40 44]);

offset=[repelem(0,6) repelem(1,6) repelem(2,6) repelem(3,6)];

for i = 1:width(datax1)
    s.x{i}=datax1(:,i);
    s.y{i}=0.7*datay1(:,i)+offset(i);
end   

s.xLine{1}=[4 4]*1e-9 + 4e-12;
s.yLine{1}=[-10 10];
s.xLine{2}=[4 4]*1e-9 + 9e-12;
s.yLine{2}=[-10 10];

t = tiledlayout(1,2,'TileSpacing','compact','Padding','compact');
nexttile

s.xlim=[4-0.015+0.0025 4+0.025-0.0025]*1e-9;
s.legendPosition=[0.07 0.26 0.17 0.25];
s.legend=["$\Delta t=0ps$" "$\Delta t=1ps$" "$\Delta t=2ps$" "$\Delta t=3ps$" "$\Delta t=4ps$" "$\Delta t=5ps$"];
plotEdition(s)

nexttile

s = rmfield(s, 'x');
s = rmfield(s, 'y');

s.xLine{1}=[4 4]*1e-9 + 4e-12;
s.yLine{1}=[-10 10];
s.xLine{2}=[4 4]*1e-9 - 1e-12;
s.yLine{2}=[-10 10];

for i = 1:width(datax2)
    s.x{i}=datax2(:,i);
    s.y{i}=0.7*datay2(:,i)+offset(i);
end  

s.xlim=[4-0.020 4+0.015]*1e-9 + 2.5e-12;
s.legendPosition=[0.55 0.26 0.17 0.25];
s.legend=["$\Delta t=0ps$" "$\Delta t=-1ps$" "$\Delta t=-2ps$" "$\Delta t=-3ps$" "$\Delta t=-4ps$" "$\Delta t=-5ps$"];

s.latexFile=0;
plotEdition(s)