clear; clc;

// Continuous-time sine wave
f0 = 2;                // CT signal frequency
F  = 500;             // high sampling frequency
t = 0:1/F:1;          // time duration

y = sin(2*%pi*f0*t);    // continuous-time sine (discretized)

// Impulse sampling frequency
fimp = 100;
step = round(F/fimp);
pulse = zeros(y);
indices = 1:step:length(t);
pulse(indices) = 1;

// Impulse-sampled signal
ysam = y .* pulse;

// ---- BETTER VISUALIZATION ----
clf();
subplot(2,1,1)
plot(t, y);              // original sine
title("Original sine wave (20 Hz)");

subplot(2,1,2)
plot2d3(t, ysam);        // stem plot for impulses
title("Impulse Sampling at 80 Hz");
xlabel("time");
ylabel("sampled amplitude");
xgrid();
