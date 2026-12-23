% Recovered from the project report. PDF typesetting normalized.
clc; clear; close all;
%% L, C parameters
L = 550e-9;
C = 100e-12;
Z0 = sqrt(L / C);
vp = 1/ sqrt(L * C);
%% Grid setup
line_length = 10;
dz = 0.02;
Nz = round(line_length / dz);
dt = dz / vp;          % Magic time step
Nt = 800;
%% Yee grid initialization
V = zeros(1, Nz +1);
I = zeros(1, Nz);
%% Pulse parameters(FIXED to prevent cutoff)
spread = 15;
t0 = 5 * spread;
%% Load type setup
load_type = 'short';         % Options : 'short', 'open', 'matched'
RL = Z0;
%% PLOT INITIALIZATION(NO FLICKER & SUBPLOTS)
x_V = 0: dz : line_length;
x_I = (dz /2) : dz :(line_length - dz /2);
figure('Position', [100, 100, 800, 600]);
% --- Top Subplot : Voltage ---
subplot(2,1,1);
hV = plot(x_V, V, 'b', 'LineWidth', 2);
axis([0 line_length -2 2]);
title([ 'Lossless TL Voltage -', load_type ]);
ylabel('Voltage(V)');
grid on;
% --- Bottom Subplot : Current ---
subplot(2,1,2);
hI = plot(x_I, I, 'r', 'LineWidth', 2);
axis([0 line_length -0.03 0.03]);
title([ 'Lossless TL Current -', load_type ]);
xlabel('Position(m)');
ylabel('Current(A)');
grid on;
%% VIDEO SETUP
v = VideoWriter('lossless_wave.avi');
open(v);
%% Simulation Loop
for n = 1: Nt
    % Update Current
    I = I - (dt /(L * dz)) *(V(2: end) - V(1: end -1));
    % Source(hard source)
    pulse = exp(-((n - t0) / spread) ^2);
    V(1) = pulse;
    % Update Voltage(internal nodes only)
    V(2: Nz) = V(2: Nz) ...
    - (dt /(C * dz)) *(I(2: end) - I(1: end -1));
    % Boundary Conditions
    switch load_type
        case 'short'
            V(Nz +1) = 0;
        case 'open'
            V(Nz +1) = V(Nz +1) ...
            + (2* dt /(C * dz)) * I(Nz);
        case 'matched'
            alpha = dt /(2* RL * C * dz);
            beta = dt /(C * dz);
            V(Nz +1) = ((1 - alpha) /(1+ alpha)) * V(Nz +1) ...
            + (beta /(1+ alpha)) * I(Nz);
    end
    % Plotting(every 5 steps)
    if mod(n,5) ==0
        set(hV, 'YData', V);
        set(hI, 'YData', I);
        drawnow limitrate
        frame = getframe(gcf);
        writeVideo(v, frame);
    end
end
close(v);
disp('Simulation complete . Video saved as lossless_wave.avi');
