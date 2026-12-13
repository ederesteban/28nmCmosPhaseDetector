clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));
data=readmatrix(mfilename + ".csv");

datax=data(:,1:2:width(data));
datay=data(:,2:2:width(data));

s.x{1}=datax(:,5);
s.x{2}=datax(:,4);
s.x{3}=datax(:,3);
s.x{4}=datax(:,2);
s.x{5}=datax(:,1);

m=0.8;
s.y{1}=m*datay(:,5)+2;
s.y{2}=m*datay(:,4)+2;
s.y{3}=m*datay(:,3)+1;
s.y{4}=m*datay(:,2)+0;
s.y{5}=m*datay(:,1)+0;

s.xLine{1}=[4.004 4.004]*1e-9;
s.yLine{1}=[-0.5 2.5];
s.xLine{2}=[4.005 4.005]*1e-9;
s.yLine{2}=[0.6 2.5];
s.xLine{3}=[4.0082705 4.0082705]*1e-9;
s.yLine{3}=[-0.5 0.6];
s.xLine{4}=[4.009029 4.009029]*1e-9;
s.yLine{4}=[0.5 1.6];
s.xLine{5}=[4.0111668 4.0111668]*1e-9;
s.yLine{5}=[-0.5 1.6];


plotEdition(s)
