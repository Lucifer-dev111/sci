F = 1000;
t = 0:1/F:4*%pi;
y = sin(t);
fs = 10;
T = 1/fs;
pulse = zeros(y);
indicas = 1:round(F/fs):length(t);
pulse(indicas) = 1;
ysam = y.*pulse;
plot(t , ysam);




