% Servo Motor Control Simulation
% For Automatic Barrier/Gate Control

clc;
clear all;
close all;

%% MG996R Servo Motor Specifications
fprintf('=== MG996R Servo Motor Specifications ===\n');
fprintf('Operating Voltage: 4.8V - 6V\n');
fprintf('Stall Torque: 9.4 kg/cm (4.8V), 11 kg/cm (6V)\n');
fprintf('Operating Speed: 0.17s/60° (4.8V), 0.14s/60° (6V)\n');
fprintf('PWM Frequency: 50Hz (20ms period)\n');
fprintf('Pulse Width Range: 1ms - 2ms\n');
fprintf('\n');

%% Simulation Parameters
pwmFrequency = 50; % Hz
period = 1 / pwmFrequency; % seconds
pulseWidths = linspace(0.5e-3, 2.5e-3, 100); % seconds
time = linspace(0, period * 10, 1000);

%% PWM Signal Generation
pwmSignal = zeros(1, length(time));
for i = 1:length(time)
    t = mod(time(i), period);
    pwmSignal(i) = (t < 1e-3); % 1ms pulse for 0°
end

%% Create PWM signal for different angles
angles = [0, 45, 90];
figure('Name', 'Servo Motor PWM Control', 'NumberTitle', 'off');

for a = 1:length(angles)
    subplot(3, 1, a);
    
    % Calculate pulse width for angle (1ms to 2ms for 0° to 180°)
    pw = 1e-3 + (angles(a) / 180) * 1e-3;
    
    pwm = zeros(1, 1000);
    for i = 1:1000
        t = mod(i/100, 0.02);
        pwm(i) = (t < pw*1000);
    end
    
    plot(linspace(0, 0.02*10, 1000), [pwm pwm pwm], 'b-', 'LineWidth', 1);
    title(sprintf('PWM Signal for %d° Rotation (Pulse Width: %.1fms)', angles(a), pw*1000));
    xlabel('Time (ms)');
    ylabel('PWM (0/1)');
    ylim([-0.2 1.2]);
    grid on;
end

%% Simulate Barrier Operation
figure('Name', 'Barrier Gate Operation', 'NumberTitle', 'off');

%% Timeline
t_operation = [0 1 2 3 4 5 6 7 8]; % seconds
barrier_angle = [0 0 90 90 0 0 90 90 0];
barrier_status = {'CLOSED', 'OPENING', 'OPEN', 'CLOSING', ...
                  'CLOSED', 'OPENING', 'OPEN', 'CLOSING', 'CLOSED'};

plot(t_operation, barrier_angle, 'b-', 'LineWidth', 3);
title('Automatic Barrier Gate Operation');
xlabel('Time (seconds)');
ylabel('Angle (degrees)');
ylim([-10 100]);
grid on;

% Add annotations
for i = 1:length(t_operation)
    text(t_operation(i), barrier_angle(i) + 5, barrier_status{i}, ...
        'HorizontalAlignment', 'center', 'FontSize', 8);
end

%% Motor Control Logic
fprintf('=== Barrier Gate Control Logic ===\n');
fprintf('State 1: CLOSED (0°) - No vehicle detected\n');
fprintf('State 2: OPENING (0° to 90°) - Vehicle detected & QR validated\n');
fprintf('State 3: OPEN (90°) - Barrier open for vehicle passage\n');
fprintf('State 4: CLOSING (90° to 0°) - Vehicle passed, close gate\n');
fprintf('\nTiming: Open = 2s, Stay Open = 3s, Close = 2s\n');

saveas(gcf, 'servo_motor_control.png');
fprintf('\nServo motor simulation saved as servo_motor_control.png\n');
