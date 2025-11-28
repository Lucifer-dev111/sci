clear;
clc;

fs = 1000;
t = 0:1/fs:4*%pi;
y= sin(t);

Fs = 10 // sampling frequency;
pulse = 0.5*(1+squarewave(Fs*t))
y_sam = y.*pulse;
plot(t, y_sam);

