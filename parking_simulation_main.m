% IoT Based Car Parking and Online Reservation System
% MATLAB Simulation Main Script
% Author: Collins Kipngetich Kirui
% Institution: Technical University of Mombasa

clc;
clear all;
close all;

%% Simulation Parameters
numParkingSlots = 5;
simulationTime = 60; % seconds
arrivalRate = 0.1; % probability of car arrival per second
departureRate = 0.05; % probability of car departure per second

%% Initialize Parking Slots (0 = Empty, 1 = Occupied)
parkingSlots = zeros(1, numParkingSlots);
parkingHistory = zeros(simulationTime, numParkingSlots);
availableSlotsHistory = zeros(1, simulationTime);

%% System Parameters
esp32Status = false;
servoMotorAngle = 0; % 0 = closed, 90 = open
barrierStatus = 'CLOSED';
qrCodeValidated = false;
firebaseConnection = false;

%% Initialize Firebase (Simulated)
firebaseConnection = true;
fprintf('System Initialized...\n');
fprintf('Firebase Connection: %s\n', mat2str(firebaseConnection));
fprintf('Number of Parking Slots: %d\n', numParkingSlots);
fprintf('Initial Available Slots: %d\n\n', sum(parkingSlots == 0));

%% Main Simulation Loop
fprintf('=== Starting Parking System Simulation ===\n\n');

for t = 1:simulationTime
    % Random car arrival
    if rand() < arrivalRate && sum(parkingSlots == 0) > 0
        availableSlots = find(parkingSlots == 0);
        if ~isempty(availableSlots)
            slot = availableSlots(randi(length(availableSlots)));
            
            % Simulate QR Code Validation
            qrCodeValidated = true;
            if qrCodeValidated
                parkingSlots(slot) = 1;
                fprintf('Time %ds: Car arrived - Parked in Slot %d (QR Validated)\n', t, slot);
                
                % Open barrier
                servoMotorAngle = 90;
                barrierStatus = 'OPEN';
                pause(0.1);
                servoMotorAngle = 0;
                barrierStatus = 'CLOSED';
            end
        end
    end
    
    % Random car departure
    if rand() < departureRate && sum(parkingSlots == 1) > 0
        occupiedSlots = find(parkingSlots == 1);
        if ~isempty(occupiedSlots)
            slot = occupiedSlots(randi(length(occupiedSlots)));
            parkingSlots(slot) = 0;
            fprintf('Time %ds: Car departed - Slot %d now available\n', t, slot);
        end
    end
    
    % Record history
    parkingHistory(t, :) = parkingSlots;
    availableSlotsHistory(t) = sum(parkingSlots == 0);
    
    % Simulate IR Sensor Readings
    irReadings = simulateIRSensors(parkingSlots);
    
    % Update Firebase (Simulated)
    if mod(t, 5) == 0
        fprintf('  -> Firebase Updated: %d slots available\n', availableSlotsHistory(t));
    end
end

%% Display Results
fprintf('\n=== Simulation Complete ===\n');
fprintf('Final Available Slots: %d\n', sum(parkingSlots == 0));
fprintf('Total Parking Events: %d\n', sum(sum(parkingHistory)));

%% Visualization
figure('Name', 'Parking System Simulation Results', 'NumberTitle', 'off');
subplot(2,2,1);
bar(1:numParkingSlots, parkingSlots);
title('Final Parking Slot Status');
xlabel('Slot Number');
ylabel('Status (0=Empty, 1=Occupied)');
ylim([-0.2 1.2]);

subplot(2,2,2);
plot(1:simulationTime, availableSlotsHistory, 'b-', 'LineWidth', 2);
title('Available Slots Over Time');
xlabel('Time (seconds)');
ylabel('Available Slots');
grid on;

subplot(2,2,3);
imagesc(parkingHistory');
title('Parking Slot History');
xlabel('Time (seconds)');
ylabel('Slot Number');
colorbar;

subplot(2,2,4);
pie([sum(parkingSlots == 0), sum(parkingSlots == 1)], ...
    {'Available', 'Occupied'});
title('Final Occupancy Ratio');

%% Sensor Simulation Function
function irReadings = simulateIRSensors(parkingSlots)
    % Simulate IR sensor readings with small noise
    irReadings = parkingSlots + randn(1, length(parkingSlots)) * 0.05;
    irReadings = round(irReadings);
    irReadings = max(0, min(1, irReadings));
end
