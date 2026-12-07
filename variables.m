Vdc = 48;
R = 10;
L = 10e-3;

%% SPWM parameters
ma = 0.8;           % modulation index
fr = 50;            % reference (fundamental) frequency (Hz)
fc = 1000;          % carrier frequency (Hz)
mf = fc/fr;         % frequency ratio = 20
w = 2*pi*fr;        % reference angular frequency (rad/s)

%% Simulation settings
Ts = 1e-6;
Tstop = 0.2;

%% Gate drive and dead time
Vg = 15;
td = 2e-6;
Nd = round(td/Ts);