clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data=readmatrix(mfilename+".csv");
data=data(:, [7 8 5 6 1 2 3 4]);

T=1/1.25e9;

s.xLine{1}=[230 230]*1e-12;
s.yLine{1}=[-10 10];
s.xLine{2}=(80+[230 230])*1e-12;
s.yLine{2}=[-10 10];
s.xLine{3}=[1030 1030]*1e-12;
s.yLine{3}=[-10 10];
s.xLine{4}=[1830 1830]*1e-12;
s.yLine{4}=[-10 10];
s.xLine{5}=([1830 1830]-80)*1e-12;
s.yLine{5}=[-10 10];

for i=4:-1:1
    s.x{i}=data(:,2*i-1);
    s.y{i}=0.7*data(:,2*i)-i;    
end

s.y{4}=s.y{4}+0.3; 
plotEdition(s)
