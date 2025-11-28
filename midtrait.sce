clear;
clc;

f = 1000;
t = 0:1/f:1;
fs = 10;
x = sin(2*%pi*fs*t);

n = 3;
l = 2^n;
x_min = min(x);
x_max = max(x);

delta = (x_max - x_min)/l;
x_shift = x - x_min;

midrise = delta * ( floor(x_shift/delta) + 0.5 ) + x_min;

// Corrected Mid-Tread Quantizer
k = round(x / delta);
k(k < -2^(n-1)) = -2^(n-1);  // Clip to -4 for n=3
k(k > 2^(n-1)-1) = 2^(n-1)-1;  // Clip to +3 for n=3
midtread = delta * k;

// ----- PLOTS -----
clf();
subplot(3,1,1);
plot(t,x);
title("Original Signal");
xgrid();

subplot(3,1,2);
stairs(t, midrise);  // Use stairs for staircase effect
title("Mid-Rise Quantizer");
xgrid();

subplot(3,1,3);
stairs(t, midtread);  // Use stairs for staircase effect
title("Mid-Tread Quantizer");
xgrid();
