% IR Sensor Simulation for Parking Slot Detection
% IoT Based Car Parking System

clc;
clear all;
close all;

%% Simulation Parameters
numSlots = 5;
sampleRate = 10; % samples per second
duration = 10; % seconds
totalSamples = sampleRate * duration;

%% Sensor Specifications
IR_VCC = 5;        % Voltage (V)
IR_Current = 26;    % Current (mA)
detectionRange = 4; % cm
responseTime = 0.05; % seconds

%% Initialize
time = linspace(0, duration, totalSamples);
irOutput = zeros(numSlots, totalSamples);
vehiclePositions = zeros(numSlots, totalSamples);

%% Simulate Vehicle Movements
% Slot 1: Car parks at t=2s, leaves at t=8s
vehiclePositions(1, :) = (time > 2 & time < 8);

% Slot 2: Car parks at t=4s, leaves at t=9s  
vehiclePositions(2, :) = (time > 4 & time < 9);

% Slot 3: No car
vehiclePositions(3, :) = 0;

% Slot 4: Car parks at t=1s, leaves at t=6s
vehiclePositions(4, :) = (time > 1 & time < 6);

% Slot 5: Car parks at t=5s, leaves at t=10s
vehiclePositions(5, :) = (time > 5);

%% Simulate IR Sensor Output
for slot = 1:numSlots
    for i = 1:totalSamples
        if vehiclePositions(slot, i) == 1
            % Vehicle present - IR detects reflection
            irOutput(slot, i) = 1;
        else
            % No vehicle - no reflection
            irOutput(slot, i) = 0;
        end
    end
    
    % Add small delay for response time
    irOutput(slot, :) = smooth(irOutput(slot, :), 3);
end

%% Plot IR Sensor Readings
figure('Name', 'IR Sensor Simulation Results', 'NumberTitle', 'off');

% Subplot 1: All sensors
subplot(3, 1, 1);
plot(time, irOutput, 'LineWidth', 1.5);
title('IR Sensor Output - All Parking Slots');
xlabel('Time (seconds)');
ylabel('Sensor Output (0=Empty, 1=Occupied)');
legend('Slot 1', 'Slot 2', 'Slot 3', 'Slot 4', 'Slot 5', 'Location', 'best');
grid on;
ylim([-0.2 1.2]);

% Subplot 2: Available slots count
availableSlots = sum(irOutput == 0);
subplot(3, 1, 2);
plot(time, availableSlots, 'r-', 'LineWidth', 2);
title('Available Parking Slots Over Time');
xlabel('Time (seconds)');
ylabel('Available Slots');
grid on;
ylim([-0.5 5.5]);

% Subplot 3: Vehicle presence
subplot(3, 1, 3);
imagesc(time, 1:numSlots, vehiclePositions);
title('Vehicle Presence in Each Slot');
xlabel('Time (seconds)');
ylabel('Slot Number');
colorbar;
colormap([0 1 0; 1 0 0]); % Green = Empty, Red = Occupied

%% Display Statistics
fprintf('=== IR Sensor Simulation Results ===\n\n');
for slot = 1:numSlots
    occupancyTime = sum(vehiclePositions(slot, :)) / totalSamples * duration;
    fprintf('Slot %d: Occupancy Time = %.2f seconds (%.1f%%)\n', ...
        slot, occupancyTime, occupancyTime/duration*100);
end

fprintf('\nTotal Occupancy: %.1f%%\n', ...
    sum(sum(vehiclePositions)) / (numSlots * totalSamples) * 100 * duration / duration);

saveas(gcf, 'ir_sensor_simulation.png');
fprintf('\nIR sensor simulation saved as ir_sensor_simulation.png\n');
