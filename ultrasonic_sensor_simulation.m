% Ultrasonic Sensor (HC-SR04) Simulation
% For Vehicle Detection at Entry/Exit Gates

clc;
clear all;
close all;

%% HC-SR04 Specifications
fprintf('=== HC-SR04 Ultrasonic Sensor Specifications ===\n');
fprintf('Operating Voltage: 5V DC\n');
fprintf('Operating Current: 15mA\n');
fprintf('Detection Range: 2cm - 400cm\n');
fprintf('Measuring Angle: 15 degrees\n');
fprintf('Trigger Pulse: 10us TTL\n');
fprintf('Echo Output: TTL level signal\n');
fprintf('\n');

%% Simulation Parameters
sampleRate = 100; % Hz
duration = 15; % seconds
distance = linspace(0, 400, sampleRate * duration);

%% Vehicle approaching simulation
time = linspace(0, duration, length(distance));

%% Simulate vehicle distance from gate
vehicleDistance = zeros(1, length(time));
% Vehicle approaches (0 to 200cm) from t=3 to t=6
approachIdx = find(time >= 3 & time <= 6);
vehicleDistance(approachIdx) = linspace(200, 10, length(approachIdx));
% Vehicle at gate (10cm) from t=6 to t=8
atGateIdx = find(time > 6 & time <= 8);
vehicleDistance(atGateIdx) = 10;
% Vehicle leaves (10 to 200cm) from t=8 to t=11
leaveIdx = find(time > 8 & time <= 11);
vehicleDistance(leaveIdx) = linspace(10, 200, length(leaveIdx));

%% Calculate Echo Pulse Width
% Echo pulse = distance / 58 (for cm)
echoPulseWidth = vehicleDistance / 58; % in microseconds

%% Detection Signal (1 when vehicle detected within range)
detectionThreshold = 50; % cm - detection threshold
detectionSignal = (vehicleDistance < detectionThreshold & vehicleDistance > 0);

%% Plot Results
figure('Name', 'Ultrasonic Sensor Simulation', 'NumberTitle', 'off');

% Subplot 1: Vehicle Distance
subplot(3, 1, 1);
plot(time, vehicleDistance, 'b-', 'LineWidth', 2);
hold on;
plot([0 duration], [detectionThreshold detectionThreshold], 'r--', 'LineWidth', 1.5);
title('Vehicle Distance from Gate (Ultrasonic Measurement)');
xlabel('Time (seconds)');
ylabel('Distance (cm)');
legend('Vehicle Distance', 'Detection Threshold');
grid on;
ylim([0 220]);

% Subplot 2: Echo Pulse Width
subplot(3, 1, 2);
plot(time, echoPulseWidth, 'g-', 'LineWidth', 2);
title('Echo Pulse Width (Proportional to Distance)');
xlabel('Time (seconds)');
ylabel('Pulse Width (μs)');
grid on;

% Subplot 3: Detection Signal
subplot(3, 1, 3);
plot(time, detectionSignal, 'r-', 'LineWidth', 2);
title('Vehicle Detection Signal (Gate Trigger)');
xlabel('Time (seconds)');
ylabel('Detection (0/1)');
ylim([-0.2 1.2]);
grid on;

%% Event Detection
fprintf('=== Ultrasonic Sensor Event Detection ===\n');
fprintf('Vehicle Approach: t = 3.0s (Distance: 200cm)\n');
fprintf('Vehicle at Gate: t = 6.0s (Distance: 10cm) - TRIGGER CAMERA\n');
fprintf('Vehicle Departure: t = 8.0s (Distance: 10cm -> 200cm)\n');
fprintf('No Vehicle: t = 11.0s onwards\n');

saveas(gcf, 'ultrasonic_sensor_simulation.png');
fprintf('\nUltrasonic sensor simulation saved as ultrasonic_sensor_simulation.png\n');
