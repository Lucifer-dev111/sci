clear; clc;

A = 2;
alpha = -1;
t = 0:0.001:5;

y = A * exp(alpha * t);

plot(t, y);
xlabel("time");
ylabel("amplitude");
title("continuous time signal");
xgrid();
