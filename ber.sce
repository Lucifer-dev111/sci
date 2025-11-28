clear; clc; close;

Nbits = 1e6
Eb_No_db =0:1:12
Ber_sim = zeros(1, length(Eb_No_db));
Ber_theory = zeros(1, length(Eb_No_db));

bits = grand(1,Nbits , "uin" ,0,1)
symbols = 2*bits-1;

for k = 1: length(Eb_No_db)
    Eb_No = 10^(Eb_No_db(k)/10)
    No = 1/Eb_No
    
    noise = sqrt(No/2) * grand(1, Nbits, "nor", 0, 1);

    
    rx = symbols +noise
    
    bits_hat = rx>0
    
    Ber_sim(k) = sum(bits_hat <> bits)/Nbits
    Ber_theory(k) = 0.5* erfc(sqrt(Eb_No));
    
end

figure()

subplot(2,1,1)
semilogy(Eb_No_db , Ber_theory)
subplot(2,1,2)

