clear all
close all 
clc

format long

addpath('..');

eval(fileread(mfilename + ".txt"));

data=readmatrix(mfilename + ".csv");

s.x{1}=data(:,3);
s.y{1}=data(:,4);
s.x{2}=data(:,7);
s.y{2}=data(:,8);

figure; hold on
plotEdition(s)
