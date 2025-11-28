clear; clc; close;


N = 200; // no symbol
snr = 5;
Eb = 10^(snr/10);


bits = round(rand(1, 2*N)); // no of bits


b1 = bits(1:2:$);
b2 = bits(2:2:$);


I = 1 - 2*b1;
Q = 1 - 2*b2;


tx = (I + %i*Q) / sqrt(2);


Es = 1;
N0 = Es / (2*Eb);
noise = sqrt(N0) * (rand(1,N) + %i*rand(1,N));

rx = tx + noise;


clf();
subplot(1,2,1);
plot(real(tx), imag(tx), 'x');
title("QPSK Constellation (NO Noise)");
xlabel("In-Phase (I)");
ylabel("Quadrature (Q)");
xgrid();


subplot(1,2,2);
plot(real(rx), imag(rx), 'x');
title("QPSK Constellation WITH AWGN ");
xlabel("In-Phase (I)");
ylabel("Quadrature (Q)");
xgrid();

