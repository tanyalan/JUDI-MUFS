%%
clc;clear;
warning('off', 'all');
addpath('JUDI_MUFS');
addpath('Dataset');
%% load data
filename = 'COIL20_missingratio0.3.mat';
load(filename); %The dataset contains 30% of the samples randomly removed, serving as missing data.


%% Performance evaluation
[ACC,NMI,ACC_std,NMI_std,ACC_fea,NMI_fea] = PerformanceEvaluation(X_E,Y,filename);
fprintf('ACC: %.4f, ACC_std: %.4f, ACC_feanum: %d\n', ACC,ACC_std,ACC_fea);
fprintf('NMI: %.4f, NMI_std: %.4f, NMI_feanum: %d\n', NMI,NMI_std,NMI_fea);