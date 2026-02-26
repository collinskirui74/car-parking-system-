% QR Code Authentication Simulation
% For Vehicle Entry Verification

clc;
clear all;
close all;

%% QR Code Authentication Process
fprintf('=== QR Code Authentication System ===\n\n');

%% QR Code Generation Parameters
fprintf('QR Code Data Structure:\n');
fprintf('- Reservation ID: Unique 8-character alphanumeric\n');
fprintf('- Timestamp: Date and time of booking\n');
fprintf('- Slot Number: Allocated parking space\n');
fprintf('- Validity Status: Active/Expired\n');
fprintf('- Vehicle Plate: License plate number\n\n');

%% Simulated QR Code Data
reservationID = 'PARK-2026-0123';
timestamp = '2026-01-21 14:30:00';
slotNumber = 3;
validityStatus = 'ACTIVE';
plateNumber = 'KCC 123A';

fprintf('=== Generated QR Code Data ===\n');
fprintf('Reservation ID: %s\n', reservationID);
fprintf('Booking Time: %s\n', timestamp);
fprintf('Allocated Slot: %d\n', slotNumber);
fprintf('Status: %s\n', validityStatus);
fprintf('Vehicle Plate: %s\n\n', plateNumber);

%% QR Code Validation Flow
figure('Name', 'QR Code Authentication Flow', 'NumberTitle', 'off');

%% Step 1: QR Scan
rectangle('Position', [100, 350, 250, 80], 'LineWidth', 2, ...
    'EdgeColor', 'b', 'FaceColor', [0.9 0.9 1]);
text(225, 400, 'STEP 1: QR SCAN', 'FontSize', 12, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(225, 375, 'ESP32-CAM captures QR Code', 'FontSize', 10, ...
    'HorizontalAlignment', 'center');

%% Arrow 1
annotation('arrow', [0.3 0.3], [0.4 0.45], 'LineWidth', 1.5, 'Color', 'k');

%% Step 2: Decode
rectangle('Position', [350, 350, 250, 80], 'LineWidth', 2, ...
    'EdgeColor', 'g', 'FaceColor', [0.9 1 0.9]);
text(475, 400, 'STEP 2: DECODE', 'FontSize', 12, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(475, 375, 'Extract reservation data', 'FontSize', 10, ...
    'HorizontalAlignment', 'center');

%% Arrow 2
annotation('arrow', [0.475 0.475], [0.4 0.35], 'LineWidth', 1.5, 'Color', 'k');

%% Step 3: Verify
rectangle('Position', [450, 200, 250, 80], 'LineWidth', 2, ...
    'EdgeColor', 'y', 'FaceColor', [1 1 0.8]);
text(575, 250, 'STEP 3: VERIFY', 'FontSize', 12, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(575, 225, 'Check against Firebase database', 'FontSize', 10, ...
    'HorizontalAlignment', 'center');

%% Arrow 3
annotation('arrow', [0.575 0.575], [0.25 0.2], 'LineWidth', 1.5, 'Color', 'k');

%% Step 4: Decision
rectangle('Position', [450, 80, 250, 100], 'LineWidth', 2, ...
    'EdgeColor', 'm', 'FaceColor', [1 0.9 1]);
text(575, 140, 'STEP 4: DECISION', 'FontSize', 12, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(575, 115, 'Valid → Open Barrier', 'FontSize', 10, ...
    'HorizontalAlignment', 'center', 'Color', 'g');
text(575, 95, 'Invalid → Reject Entry', 'FontSize', 10, ...
    'HorizontalAlignment', 'center', 'Color', 'r');

%% Validation Simulation
fprintf('=== Authentication Simulation ===\n\n');

% Test Cases
testCases = {
    'PARK-2026-0123', '2026-01-21 14:30:00', 3, 'ACTIVE', 'Valid';
    'PARK-2026-0099', '2026-01-20 10:00:00', 2, 'EXPIRED', 'Invalid - Expired';
    'PARK-2026-0123', '2026-01-21 14:30:00', 5, 'ACTIVE', 'Invalid - Wrong Slot';
    'INVALID', '2026-01-21 15:00:00', 1, 'N/A', 'Invalid - No Reservation';
};

fprintf('%-20s %-20s %-10s %-10s %-25s\n', ...
    'ReservationID', 'Timestamp', 'Slot', 'Status', 'Result');
fprintf('%s\n', repmat('-', 1, 95));

for i = 1:size(testCases, 1)
    fprintf('%-20s %-20s %-10s %-10s %-25s\n', ...
        testCases{i,1}, testCases{i,2}, num2str(testCases{i,3}), ...
        testCases{i,4}, testCases{i,5});
end

fprintf('\n=== Authentication Result ===\n');
fprintf('Reservation: %s\n', reservationID);
fprintf('Database Check: VALID\n');
fprintf('Slot Match: YES (Slot %d)\n', slotNumber);
fprintf('Time Validity: ACTIVE\n');
fprintf('>>> ACCESS GRANTED <<<\n');

saveas(gcf, 'qr_code_authentication.png');
fprintf('\nQR authentication diagram saved as qr_code_authentication.png\n');
