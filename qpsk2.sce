clear; clc;

bits = [1 0 1 0 0 1 0 1 1 0];
n = 50;
fc = 2;
amp = 1;

// time vectors
time_bits  = 0:1/n:10-1/n;    // 500 samples
t_sym      = 0:1/n:1-1/n;     // 50 samples (per symbol)
time_qpsk  = 0:1/n:5-1/n;     // 250 samples

// NRZ bit expansion
bitpulse = kron(bits, ones(1,n));

// ---------------- QPSK MODULATION ----------------
qpsk = [];

for i = 1:2:10
    b1 = bits(i);
    b2 = bits(i+1);

    // I-Q mapping
    I = 1 - 2*b1;     // 0→+1, 1→–1
    Q = 1 - 2*b2;

    // QPSK symbol (50 samples)
    sym = (I*cos(2*%pi*fc*t_sym) + Q*sin(2*%pi*fc*t_sym)) / sqrt(2);

    qpsk = [qpsk sym];    // append symbol
end

// ---------------- DEMOD (same length = 250) ----------------
decoded = [];

for k = 1:5
    idx = (k-1)*n + 1 : k*n;

    Iref = cos(2*%pi*fc*t_sym);
    Qref = sin(2*%pi*fc*t_sym);

    I_val = sum(qpsk(idx).*Iref);
    Q_val = sum(qpsk(idx).*Qref);

    if (I_val > 0 & Q_val > 0)
        decoded = [decoded 0 0];
    elseif (I_val > 0 & Q_val < 0)
        decoded = [decoded 0 1];
    elseif (I_val < 0 & Q_val > 0)
        decoded = [decoded 1 0];
    else
        decoded = [decoded 1 1];
    end
end

demod = kron(decoded, ones(1,n));

// ---------------- PLOTS ----------------
clf();

subplot(3,1,1)
plot(time_bits, bitpulse);
title("Input NRZ Bits");

subplot(3,1,2)
plot(time_qpsk, qpsk);
title("QPSK Modulated Signal");

subplot(3,1,3)
plot(time_bits, demod);
title("Demodulated Bits");

disp("Decoded bits:");
disp(decoded);
