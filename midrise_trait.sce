clear; clc;

n = 2;

fs = 1000;
t = 0:1/fs:1;
x = 2*sin(2*%pi*10*t);

L = 2^n;

xmin = min(x);
xmax = max(x);

// ------ MID-RISE DELTA ------
Delta_rise = (xmax - xmin) / L;

// ------ MID-TREAD DELTA ------
Delta_tread = (xmax - xmin) / (L);

// ----- MID-RISE -----
x_shift = x - xmin;
midrise = Delta_rise * ( floor(x_shift / Delta_rise) + 0.5 ) + xmin;

// ----- MID-TREAD -----
midtread = Delta_tread * round( x / Delta_tread );


// -------- PLOT -------- //
subplot(3,1,1);
plot(t, x);
title("Original Signal");
xgrid();

subplot(3,1,2);
plot(t, midrise);
title("MID-RISE Quantizer Output");
xgrid();

subplot(3,1,3);
plot(t, midtread);
title("MID-TREAD Quantizer Output (With 0 Level)");
xgrid();
