clear;
clc;
A = 1;
rb = 1
Tb = 1/rb
N = 2000
f = linspace(-10 , 10, N)

S = (A^2*Tb/4).*sinc((f*Tb)).^2;


delta = zeros(f);

absf = abs(f)
[mini , idx] = min(absf)
delta(idx) = A^2/4

S_total = S+ delta

plot(f,S_total)



