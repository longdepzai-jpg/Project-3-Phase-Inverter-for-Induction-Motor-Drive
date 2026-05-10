clear all

clc

%% Thong so dong co KDB
Pdm = 1100; % Cong suat dinh muc
Udm = 400/sqrt(3); % Dien ap pha dinh muc
Idm = 2.742413779; % Dong dien pha dinh muc
fn = 50; % Tan so dinh muc
cosphi = 0.71; % he so cong suat
n = 1447; % Toc do dinh muc
pp = 2; % So doi cuc
J=0.00372; % Mo men quan tinh
Mdm=Pdm/(n/(30/pi));
%% Tinh toan tham so dong co
sinphi=sqrt(1-cosphi*cosphi);
ns = 60*fn/pp; % Toc do dong bo
Zph = Udm/Idm; % tro khang pha
sn = (ns-n)/ns; % He so truot dinh muc
Rr = Zph*sn; % Dien tro rotor 
IsdN = sqrt(2)*Idm*sqrt(1-cosphi); % dong dien tao tu thong
IsqN = sqrt(2*Idm^2- IsdN^2); % dong dien tao momen
w_sl = 2*pi*fn-n*pp*2*pi/60; % Toc do truot
Xsigma = (sinphi - cosphi*IsdN/IsqN)*Udm/Idm; % Dien khang tan
Xs = sqrt(2)*Udm/IsdN - Xsigma; % Dien khang chinh
Rs = w_sl/(2*pi*fn)*IsdN/IsqN*Xs; % Dien tro rotor
%Rr=Rs;
sigma = Xsigma/Xs; % He so tan
Ts = Xs/(2*pi*fn*Rs); % Hang so thoi gian stator
Tr = IsqN/(w_sl*IsdN); % hang so thoi gian rotor
Ls = Ts*Rs; % Dien cam stator
Lr = Tr*Rr; % Dien cam rotor
Lm = sqrt(Ls*Lr*(1-sigma)); % Ho cam
L_s = Ls-Lm; % Dien cam tan stator
L_r = Lr-Lm; % Dien cam tan rotor
Ls_sigma=sigma*Ls;
%kr = ns/n; % He so quy doi
P=pp*2;
Llr=L_r;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
Phir_ref=Lm*IsdN;
Vdc=700;

%% Thong so co ban dong co
%Pdm
%Udm
%fn
%J
%Rs
%Rr
%Lm
%L_s
%L_r


%% Tinh toan bo dieu khien
f=5000; % Tan so dong cat
% Bo dieu khien dong isd------------------------
Tsigma=1/(1/sigma/Ts+(1-sigma)/sigma/Tr);
KA=1/(1+(1-sigma)/Tr*Ts);
TA=Ts*sigma*KA;
%pi-----------------------
Kp_isd=Rs*TA/(2*KA*Tsigma);
Ki_isd=Rs/(2*KA*Tsigma);
Ti_isd=TA;

% Bo dieu khien dong isq-------------------------
%pi-----------------------
Kp_isq=Kp_isd;
Ki_isq=Ki_isd;
Ti_isq=Ti_isd;

% Bo dieu khien tu thong rotor------------------
Tflux=5*TA;
%pi-------------------
Kp_flux=Tr/(2*Lm*Tflux);
Ki_flux=1/(2*Lm*Tflux);
%Ti=Tr;

% Bo dieu khien toc do--------------------------
Tomega=10*TA;
Ts_omega=2*Ti_isq+Tomega;
Komega=1e-2;
Ks=pp*Komega;
%pi--------------
Kp_omega=J/(2*Komega*Ts_omega);
Ti_omega=4*Ts_omega;
Ki_omega=J/(8*Komega*Ts_omega^2);

%% Ve do thi



