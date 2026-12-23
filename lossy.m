% Recovered from the project report. PDF typesetting normalized.
clc; clear; close all;
%% R, G, L, C
L = 550e-9;              % H/m
C = 100e-12;             % F/m
R = 5;                     % Ohm / m   (conductor loss)
G = 0.001;                 % S/m       (dielectric loss)
Z0 = sqrt(L / C);
vp = 1/ sqrt(L * C);
%% Grid
line_length = 10;
dz = 0.04;
Nz = round(line_length / dz);
dt = 0.99* dz / vp;         % slightly below magic step(safer for lossy)
Nt = 600;
%% Arrays
V = zeros(1, Nz +1);
I = zeros(1, Nz);
%% Source
spread = 10;
t0 = 5 * spread;
%% LOAD TYPE
load_type = 'short';
RL = Z0;
%% LOSS COEFFICIENTS
aI = (1 - R * dt /(2* L)) ./ (1 + R * dt /(2* L));
bI = (dt /(L * dz)) ./ (1 + R * dt /(2* L));
aV = (1 - G * dt /(2* C)) ./ (1 + G * dt /(2* C));
bV = (dt /(C * dz)) ./ (1 + G * dt /(2* C));
%% PLOT INITIALIZATION(SUBPLOTS & NO FLICKER)
x_V = 0: dz : line_length;
x_I = (dz /2) : dz :(line_length - dz /2);
figure('Position', [100, 100, 800, 600]);
% --- Top Subplot : Voltage ---
subplot(2,1,1);
hV = plot(x_V, V, 'b', 'LineWidth', 2);
axis([0 line_length -2 2]);
title([ 'Lossy Transmission Line Voltage -', load_type ]);
ylabel('Voltage(V)');
grid on;
% --- Bottom Subplot : Current ---
subplot(2,1,2);
hI = plot(x_I, I, 'r', 'LineWidth', 2);
axis([0 line_length -0.03 0.03]);
title([ 'Lossy Transmission Line Current -', load_type ]);
xlabel('Position(m)');
ylabel('Current(A)');
grid on;
%% VIDEO SETUP
v = VideoWriter('lossy_wave.avi');
v.FrameRate = 10;
v.Quality = 100;
open(v);
set(gcf, 'Renderer', 'opengl');
%% SIMULATION
for n = 1: Nt
    % Update Current(lossy)
    I = aI .* I - bI .*(V(2: end) - V(1: end -1));
    % Source(hard source)
    pulse = exp(-((n - t0) / spread) ^2);
    V(1) = pulse;
    % Update Voltage(lossy, internal nodes)
    V(2: Nz) = aV .* V(2: Nz) ...
    - bV .*(I(2: end) - I(1: end -1));
    % Boundary Conditions
    switch load_type
        case 'short'
            V(Nz +1) = 0;
        case 'open'
            V(Nz +1) = V(Nz +1) ...
            + (2* dt /(C * dz)) * I(Nz);
        case 'matched'
            alpha = dt /(2* RL * C * dz);
            beta    = dt /(C * dz);
            V(Nz +1) = ((1 - alpha) /(1+ alpha)) * V(Nz +1) ...
            + (beta /(1+ alpha)) * I(Nz);
    end
    % Plot
    if mod(n,5) ==0
        set(hV, 'YData', V);
        set(hI, 'YData', I);
        drawnow limitrate
        drawnow
        pause(0.001)
        frame = getframe(gcf);
        if ~isempty(frame.cdata)
            writeVideo(v, frame);
    end
end
end
close(v);
disp('Simulation complete . Video saved as lossy_wave.avi');
