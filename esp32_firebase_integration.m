% ESP32 Communication & Firebase Integration Simulation
% IoT Based Car Parking System

clc;
clear all;
close all;

%% ESP32 Specifications
fprintf('=== ESP32 Microcontroller Specifications ===\n');
fprintf('Processor: Xtensa LX6 Dual-Core 32-bit\n');
fprintf('Clock Frequency: 240 MHz\n');
fprintf('Flash Memory: 4 MB\n');
fprintf('Wi-Fi: 802.11 b/g/n\n');
fprintf('Bluetooth: 4.2 BR/EDR/BLE\n');
fprintf('GPIO Pins: 34\n');
fprintf('ADC: 12-bit SAR ADC\n');
fprintf('Operating Voltage: 3.3V\n');
fprintf('\n');

%% Network Configuration
ssid = 'ParkingSystem_Network';
password = 'parking123';
firebaseURL = 'https://parking-system-123.firebaseio.com';
apiKey = 'AIzaSyD1234567890abcdefghijklmnop';

fprintf('=== Network Configuration ===\n');
fprintf('Wi-Fi SSID: %s\n', ssid);
fprintf('Firebase URL: %s\n', firebaseURL);
fprintf('API Key: %s\n\n', apiKey);

%% Communication Protocol
fprintf('=== Communication Protocol ===\n');
fprintf('Protocol: HTTP/HTTPS (REST API)\n');
fprintf('Data Format: JSON\n');
fprintf('Update Rate: Every 5 seconds\n');
fprintf('Method: PUT (update), GET (retrieve)\n\n');

%% Simulate Data Transmission
figure('Name', 'ESP32-Firebase Communication', 'NumberTitle', 'off');

%% Timeline
time = 0:1:60; % seconds
dataPackets = zeros(1, length(time));

% Simulate data transmission events
for t = 1:length(time)
    if mod(t, 5) == 0  % Every 5 seconds
        dataPackets(t) = 1;
    end
end

subplot(3, 2, 1);
stem(time, dataPackets, 'filled');
title('Data Transmission Events');
xlabel('Time (seconds)');
ylabel('Packet (1=Send, 0=Idle)');
grid on;

%% Simulate Sensor Data
subplot(3, 2, 2);
slot1Data = round(rand(1, length(time)));
slot2Data = round(rand(1, length(time)));
slot3Data = zeros(1, length(time));
slot4Data = round(rand(1, length(time)));
slot5Data = round(rand(1, length(time)));

plot(time, slot1Data, 'r-', time, slot2Data, 'g-', time, slot3Data, 'b-', ...
    time, slot4Data, 'm-', time, slot5Data, 'c-', 'LineWidth', 1.5);
title('Parking Slot Status (Sensor Data)');
xlabel('Time (seconds)');
ylabel('Status (0=Empty, 1=Occupied)');
legend('Slot 1', 'Slot 2', 'Slot 3', 'Slot 4', 'Slot 5');
grid on;

%% Firebase JSON Structure
subplot(3, 2, [3 4]);
axis off;
jsonStructure = {
    '{'
    '  "parking_system": {'
    '    "timestamp": "2026-01-21T14:30:00Z",'
    '    "slots": {'
    '      "slot_1": {'
    '        "status": "occupied",'
    '        "sensor_value": 1,'
    '        "last_updated": "2026-01-21T14:25:00Z"'
    '      },'
    '      "slot_2": {'
    '        "status": "empty",'
    '        "sensor_value": 0,'
    '        "last_updated": "2026-01-21T14:28:00Z"'
    '      },'
    '      ...'
    '    },'
    '    "gate": {'
    '      "status": "closed",'
    '      "last_opened": "2026-01-21T14:20:00Z"'
    '    }'
    '  }'
    '}'
};
text(0.1, 0.9, 'Firebase JSON Structure:', 'FontSize', 12, 'FontWeight', 'bold');
textBox(0.1, 0.75, strjoin(jsonStructure, '\n'), 'Monospace');

%% Latency Measurement
subplot(3, 2, 5);
latency = randn(1, 50) * 20 + 100; % ms (mean 100ms, std 20ms)
latency = max(50, min(200, latency)); % clamp between 50-200ms
histogram(latency, 20, 'FaceColor', [0.2 0.6 0.8]);
title('Network Latency Distribution');
xlabel('Latency (ms)');
ylabel('Frequency');
grid on;

%% Connection Status
subplot(3, 2, 6);
status = {'Connected', 'Connected', 'Connected', 'Disconnected', 'Connected', ...
          'Connected', 'Connected', 'Reconnecting', 'Connected', 'Connected'};
colors = [0 1 0; 0 1 0; 0 1 0; 1 0 0; 0 1 0; 0 1 0; 0 1 0; 1 0.5 0; 0 1 0; 0 1 0];
bar(1:10, ones(1,10), 'FaceColor', 'flat', 'CData', colors');
title('Wi-Fi Connection Status');
xlabel('Time Check');
ylabel('Status');
set(gca, 'XTickLabel', status);
xtickangle(45);

%% Data Transmission Log
fprintf('=== Simulated Data Transmission Log ===\n\n');
fprintf('%-10s %-15s %-15s %-15s %-15s\n', ...
    'Time', 'Slot 1', 'Slot 2', 'Slot 3', 'Available');
fprintf('%s\n', repmat('-', 1, 70));

for t = 0:5:60
    s1 = num2str(round(rand()));
    s2 = num2str(round(rand()));
    s3 = num2str(round(rand()));
    available = num2str(5 - str2num(s1) - str2num(s2) - str2num(s3));
    fprintf('%-10d %-15s %-15s %-15s %-15s\n', t, s1, s2, s3, available);
end

saveas(gcf, 'esp32_firebase_communication.png');
fprintf('\nESP32-Firebase communication diagram saved as esp32_firebase_communication.png\n');
