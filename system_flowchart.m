% System Flowchart Diagram
% IoT Based Car Parking and Online Reservation System

clc;
clear all;
close all;

fig', [100, = figure('Position', 100, 100, 1000, 800], ...
    'Name', 'System Flowchart', ...
    'NumberTitle', 'off');
whitebg(fig, 'white');

%% Title
text(500, 770, 'IoT Based Car Parking System - Flowchart', ...
    'FontSize', 16, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

%% Start
drawBox(500, 720, 120, 40, 'Start', 'b');

%% Arrow
drawArrow(500, 700, 500, 680);

%% User Opens App
drawBox(500, 660, 140, 40, 'Open Web/Mobile App', 'g');

%% Arrow
drawArrow(500, 640, 500, 620);

%% Check Availability
drawBox(500, 600, 160, 40, 'View Available Slots', 'g');

%% Arrow
drawArrow(500, 580, 500, 560);

%% Decision - Reserve?
drawDiamond(500, 520, 140, 'Reserve Slot?');

%% Arrow Yes
drawArrow(450, 520, 350, 520);
drawBox(300, 500, 100, 40, 'Make Payment', 'm');

%% Arrow from Payment
drawArrow(300, 480, 300, 460);
drawBox(300, 440, 120, 40, 'Get QR Code', 'c');

%% Arrow to Arrival
drawArrow(360, 440, 440, 440);

%% Arrow No (from Reserve?)
drawArrow(550, 520, 650, 520);
drawBox(700, 500, 140, 40, 'Cancel / Exit', 'r');

%% Vehicle Arrival
drawArrow(440, 420, 440, 400);
drawBox(440, 380, 140, 40, 'Vehicle Arrives', 'y');

%% Arrow
drawArrow(440, 360, 440, 340);

%% Ultrasonic Detection
drawBox(440, 320, 160, 40, 'Ultrasonic Detects Car', 'y');

%% Arrow
drawArrow(440, 300, 440, 280);

%% Activate Camera
drawBox(440, 260, 140, 40, 'ESP32-CAM Activates', 'y');

%% Arrow
drawArrow(440, 240, 440, 220);

%% Scan QR Code
drawBox(440, 200, 140, 40, 'Scan QR Code', 'y');

%% Arrow
drawArrow(440, 180, 440, 160);

%% Decision - Valid?
drawDiamond(440, 120, 120, 'QR Valid?');

%% Arrow Yes
drawArrow(380, 120, 300, 120);
drawBox(240, 100, 140, 40, 'Open Barrier (Servo)', 'g');

%% Arrow from Open Barrier
drawArrow(240, 80, 240, 60);
drawBox(240, 40, 140, 40, 'Park Vehicle', 'g');

%% Arrow to End
drawArrow(300, 40, 500, 40);
drawArrow(500, 60, 500, 100);
drawDiamond(500, 120, 120, 'QR Valid?');

%% Arrow No (Invalid)
drawArrow(500, 60, 600, 60);
drawBox(650, 40, 140, 40, 'Reject Entry', 'r');

%% Final Arrow
drawArrow(720, 80, 720, 140);
drawBox(720, 180, 100, 40, 'End', 'b');

%% IR Sensor Monitoring (Parallel Process)
drawBox(650, 260, 160, 40, 'IR Sensors Monitor', 'c');
drawArrow(580, 260, 620, 260);
drawArrow(650, 280, 650, 320);
drawBox(650, 340, 160, 40, 'Update Firebase DB', 'c');
drawArrow(650, 360, 650, 380);
drawBox(650, 400, 160, 40, 'Update Web Dashboard', 'c');

%% Save
saveas(fig, 'system_flowchart.png');
fprintf('Flowchart saved as system_flowchart.png\n');

%% Helper Functions
function drawBox(x, y, w, h, textStr, color)
    colors = struct('r', [1 0.8 0.8], 'g', [0.8 1 0.8], 'b', [0.8 0.8 1], ...
                    'y', [1 1 0.8], 'c', [0.8 1 1], 'm', [1 0.8 1]);
    c = colors.(color);
    rectangle('Position', [x-w/2, y-h/2, w, h], ...
        'LineWidth', 1.5, 'EdgeColor', 'k', 'FaceColor', c);
    text(x, y, textStr, 'FontSize', 9, ...
        'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
end

function drawDiamond(x, y, size, textStr)
    pts = [x, y+size/2; x+size/2, y; x, y-size/2; x-size/2, y];
    fill(pts(:,1), pts(:,2), [0.9 0.9 1], 'LineWidth', 1.5, 'EdgeColor', 'k');
    text(x, y, textStr, 'FontSize', 8, ...
        'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
end

function drawArrow(x1, y1, x2, y2)
    annotation('arrow', [x1/1000 x2/1000], [y1/800 y2/800], ...
        'LineWidth', 1, 'Color', 'k');
end
