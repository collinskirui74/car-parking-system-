% Complete Hardware Circuit Diagram
% IoT Based Car Parking and Online Reservation System

clc;
 all;

fig',clear all;
close [50, = figure('Position', 50, 50, 1200, 900], ...
    'Name', 'Hardware Circuit Diagram', ...
    'NumberTitle', 'off');
whitebg(fig, 'white');

%% Title
text(600, 870, 'IoT Based Car Parking System - Hardware Circuit Diagram', ...
    'FontSize', 16, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

%% ============ POWER SUPPLY SECTION ============
rectangle('Position', [50, 700, 200, 100], 'LineWidth', 2, ...
    'EdgeColor', [0.6 0.6 0.2], 'FaceColor', [1 1 0.9]);
text(150, 770, 'POWER SUPPLY', 'FontSize', 12, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(150, 745, '12V DC Input', 'FontSize', 10, ...
    'HorizontalAlignment', 'center');
text(150, 725, 'LM7805 Regulator', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');
text(150, 710, '5V Output for ESP32/Sensors', 'FontSize', 8, ...
    'HorizontalAlignment', 'center');

%% Arrow to ESP32
annotation('arrow', [0.2 0.25], [0.7 0.7], 'LineWidth', 2, 'Color', 'k');
annotation('textarrow', [0.22 0.24], [0.69 0.69], 'String', '5V', ...
    'FontSize', 8);

%% ============ ESP32 MICROCONTROLLER ============
rectangle('Position', [250, 680, 180, 140], 'LineWidth', 2, ...
    'EdgeColor', [0.8 0.2 0.2], 'FaceColor', [1 0.9 0.9]);
text(340, 800, 'ESP32 MICROCONTROLLER', 'FontSize', 11, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(340, 775, 'GPIO Pins Configuration:', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');
text(340, 755, 'D4  - IR Slot 1', 'FontSize', 8, 'FontName', 'Courier');
text(340, 740, 'D5  - IR Slot 2', 'FontSize', 8, 'FontName', 'Courier');
text(340, 725, 'D18 - IR Slot 3', 'FontSize', 8, 'FontName', 'Courier');
text(340, 710, 'D19 - IR Slot 4', 'FontSize', 8, 'FontName', 'Courier');
text(340, 695, 'D21 - IR Slot 5', 'FontSize', 8, 'FontName', 'Courier');

%% ============ ESP32-CAM ============
rectangle('Position', [480, 720, 150, 100], 'LineWidth', 2, ...
    'EdgeColor', [0.2 0.4 0.8], 'FaceColor', [0.9 0.95 1]);
text(555, 790, 'ESP32-CAM', 'FontSize', 11, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(555, 770, 'QR Code Scanner', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');
text(555, 755, 'GPIO 1  - TX (Serial)', 'FontSize', 8, 'FontName', 'Courier');
text(555, 740, 'GPIO 3  - RX (Serial)', 'FontSize', 8, 'FontName', 'Courier');
text(555, 725, 'GPIO 0  - Flash LED', 'FontSize', 8, 'FontName', 'Courier');

%% Connection ESP32 to CAM
annotation('arrow', [0.43 0.48], [0.74 0.78], 'LineWidth', 1.5, 'Color', 'k');
annotation('textarrow', [0.44 0.46], [0.75 0.77], 'String', 'UART', ...
    'FontSize', 8);

%% ============ ULTRASONIC SENSORS ============
rectangle('Position', [680, 720, 140, 100], 'LineWidth', 2, ...
    'EdgeColor', [0.2 0.6 0.2], 'FaceColor', [0.95 1 0.95]);
text(750, 790, 'ULTRASONIC SENSORS', 'FontSize', 10, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(750, 770, 'HC-SR04 (Entry Gate)', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');
text(750, 755, 'GPIO 12 - Trigger', 'FontSize', 8, 'FontName', 'Courier');
text(750, 740, 'GPIO 14 - Echo', 'FontSize', 8, 'FontName', 'Courier');
text(750, 725, 'HC-SR04 (Exit Gate)', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');

%% Connection to ESP32
annotation('arrow', [0.53 0.62], [0.78 0.78], 'LineWidth', 1.5, 'Color', 'k');

%% ============ IR SENSORS ============
rectangle('Position', [250, 450, 400, 180], 'LineWidth', 2, ...
    'EdgeColor', [0.2 0.6 0.2], 'FaceColor', [0.95 1 0.95]);
text(450, 610, 'INFRARED (IR) SENSORS - PARKING SLOT DETECTION', ...
    'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

% Draw 5 IR sensor boxes
for i = 1:5
    x = 270 + (i-1)*75;
    rectangle('Position', [x, 470, 65, 110], 'LineWidth', 1.5, ...
        'EdgeColor', [0.3 0.7 0.3], 'FaceColor', [1 1 1]);
    text(x+32, 570, sprintf('IR SENSOR %d', i), 'FontSize', 9, ...
        'HorizontalAlignment', 'center');
    text(x+32, 555, 'VCC (5V)', 'FontSize', 7, 'FontName', 'Courier', 'Color', 'r');
    text(x+32, 540, 'GND', 'FontSize', 7, 'FontName', 'Courier', 'Color', 'k');
    text(x+32, 525, 'OUT → GPIO', 'FontSize', 7, 'FontName', 'Courier', 'Color', 'b');
end

%% Connection to ESP32
annotation('arrow', [0.28 0.28], [0.68 0.63], 'LineWidth', 1.5, 'Color', 'k');
annotation('arrow', [0.38 0.38], [0.68 0.63], 'LineWidth', 1.5, 'Color', 'k');
annotation('arrow', [0.48 0.48], [0.68 0.63], 'LineWidth', 1.5, 'Color', 'k');
annotation('arrow', [0.58 0.58], [0.68 0.63], 'LineWidth', 1.5, 'Color', 'k');
annotation('arrow', [0.68 0.68], [0.68 0.63], 'LineWidth', 1.5, 'Color', 'k');

%% ============ SERVO MOTORS (BARRIERS) ============
rectangle('Position', [250, 300, 280, 120], 'LineWidth', 2, ...
    'EdgeColor', [0.6 0.2 0.6], 'FaceColor', [1 0.95 1]);
text(390, 400, 'SERVO MOTORS - BARRIER CONTROL', ...
    'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

% Entry Servo
rectangle('Position', [270, 320, 100, 80], 'LineWidth', 1.5, ...
    'EdgeColor', [0.7 0.3 0.7], 'FaceColor', [1 1 1]);
text(320, 370, 'ENTRY BARRIER', 'FontSize', 9, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(320, 355, 'GPIO 26 - PWM', 'FontSize', 8, 'FontName', 'Courier');
text(320, 340, 'VCC (5V)', 'FontSize', 8, 'FontName', 'Courier');
text(320, 325, 'GND', 'FontSize', 8, 'FontName', 'Courier');

% Exit Servo
rectangle('Position', [400, 320, 100, 80], 'LineWidth', 1.5, ...
    'EdgeColor', [0.7 0.3 0.7], 'FaceColor', [1 1 1]);
text(450, 370, 'EXIT BARRIER', 'FontSize', 9, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
text(450, 355, 'GPIO 27 - PWM', 'FontSize', 8, 'FontName', 'Courier');
text(450, 340, 'VCC (5V)', 'FontSize', 8, 'FontName', 'Courier');
text(450, 325, 'GND', 'FontSize', 8, 'FontName', 'Courier');

%% Connection to ESP32
annotation('arrow', [0.28 0.27], [0.45 0.42], 'LineWidth', 1.5, 'Color', 'k');
annotation('arrow', [0.40 0.40], [0.45 0.42], 'LineWidth', 1.5, 'Color', 'k');

%% ============ LCD DISPLAY ============
rectangle('Position', [580, 320, 160, 120], 'LineWidth', 2, ...
    'EdgeColor', [0.2 0.4 0.8], 'FaceColor', [0.95 0.95 1]);
text(660, 420, 'LCD DISPLAY (16x2)', ...
    'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(660, 400, 'I2C Interface', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');
text(660, 385, 'GPIO 22 - SCL', 'FontSize', 8, 'FontName', 'Courier');
text(660, 370, 'GPIO 21 - SDA', 'FontSize', 8, 'FontName', 'Courier');
text(660, 355, 'VCC (5V)', 'FontSize', 8, 'FontName', 'Courier');
text(660, 340, 'GND', 'FontSize', 8, 'FontName', 'Courier');

%% Connection to ESP32
annotation('arrow', [0.46 0.50], [0.40 0.42], 'LineWidth', 1.5, 'Color', 'k');

%% ============ LED INDICATORS ============
rectangle('Position', [800, 320, 120, 120], 'LineWidth', 2, ...
    'EdgeColor', [0.8 0.2 0.2], 'FaceColor', [1 0.9 0.9]);
text(860, 420, 'LED INDICATORS', ...
    'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(860, 400, '5x LEDs (Slots)', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');
text(860, 380, 'GPIO 2, 15, 16,', 'FontSize', 8, 'FontName', 'Courier');
text(860, 365, '17, 18', 'FontSize', 8, 'FontName', 'Courier');
text(860, 345, 'Green = Empty', 'FontSize', 8, 'Color', [0 0.5 0]);
text(860, 330, 'Red = Occupied', 'FontSize', 8, 'Color', [0.7 0 0]);

%% ============ WIFI/INTERNET CONNECTION ============
rectangle('Position', [780, 680, 180, 100], 'LineWidth', 2, ...
    'EdgeColor', [0.2 0.4 0.8], 'FaceColor', [0.9 0.95 1]);
text(870, 760, 'Wi-Fi / INTERNET', ...
    'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(870, 740, '802.11 b/g/n', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');
text(870, 720, 'HTTPS → Firebase', 'FontSize', 9, ...
    'HorizontalAlignment', 'center');

%% ============ GROUND CONNECTIONS ============
rectangle('Position', [50, 280, 150, 50], 'LineWidth', 1, ...
    'EdgeColor', 'k', 'FaceColor', 'k');
text(125, 310, 'COMMON GROUND', 'FontSize', 9, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center', 'Color', 'w');

%% Save
saveas(fig, 'hardware_circuit_diagram.png');
fprintf('Hardware circuit diagram saved as hardware_circuit_diagram.png\n');
