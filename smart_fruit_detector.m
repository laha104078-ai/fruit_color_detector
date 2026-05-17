clc;
clear;
close all;

% Select Image
[file, path] = uigetfile({'*.jpg;*.png;*.jpeg'}, 'Select Fruit Image');

% If no file selected
if isequal(file,0)
    disp('No image selected');
    return;
end

% Read Image
img = imread(fullfile(path, file));

% Resize image
img = imresize(img, [300 300]);

% Show Original Image
figure;
imshow(img);
title('Original Image');

% Convert to double
imgDouble = im2double(img);

% Extract RGB channels
R = imgDouble(:,:,1);
G = imgDouble(:,:,2);
B = imgDouble(:,:,3);

% Calculate average color values
avgR = mean(R(:));
avgG = mean(G(:));
avgB = mean(B(:));

fprintf('Average Red: %.2f\\n', avgR);
fprintf('Average Green: %.2f\\n', avgG);
fprintf('Average Blue: %.2f\\n', avgB);

% Simple Fruit Classification
if avgR > avgG && avgR > avgB
    fruit = 'Apple or Strawberry';
elseif avgG > avgR && avgG > avgB
    fruit = 'Green Fruit / Guava';
elseif avgR > 0.5 && avgG > 0.5
    fruit = 'Banana or Mango';
else
    fruit = 'Unknown Fruit';
end

% Display Result
fprintf('\\nDetected Fruit: %s\\n', fruit);

% Create result figure
figure;
imshow(img);
title(['Prediction: ', fruit]);

% Draw text on image
text(20,30, ['Detected: ', fruit], ...
    'Color','yellow', ...
    'FontSize',16, ...
    'FontWeight','bold');

disp('Detection Complete');