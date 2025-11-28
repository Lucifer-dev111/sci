clear;
clc;

bits = round(rand(1,10))
n = 50;
amp = 1
fc = 2
time = 0:1/n :10-1/n

data = kron(bits , ones(1,n))

carrier = amp*sin(2*%pi*fc*time)

fsk_carrier_high = amp*sin(2*%pi*fc*2*time)
fsk_carrier_low = amp*sin(2*%pi*(fc/2)*time)

fsk_mod = fsk_carrier_low .*(1-data) + fsk_carrier_high .* data

// demodulation
corr_high = fsk_mod .*fsk_carrier_high
corr_low = fsk_mod .*fsk_carrier_low

fsk_demod = zeros(1,length(fsk_mod))

for i = 1:n:length(fsk_mod)
    if mean(corr_high(i:i+n-1)) > mean(corr_low(i:i+n-1)) then 
        fsk_demod(i:i+n-1) =1
    else
        fsk_demod(i:i+n-1) = 0
    end
end
subplot(3,1,1)
plot(time , data)
subplot(3,1,2)
plot(time , fsk_mod)
subplot(3,1,3)
plot(3,1,3)
plot(time , fsk_demod)
