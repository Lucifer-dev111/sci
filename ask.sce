clc ;
clear;
close;

bits = round(rand(1,10));
n = 50
t = 0:1/n:10-1/n
data = kron(bits, ones(1,n))

amp = 1
fc = 2

carrier = amp*sin(2*%pi*fc*t)
ask_mod = carrier.*data

envelope= abs(ask_mod)

ask_demod = zeros(1,length(envelope))
for i = 1:n:length(envelope)
    avg = mean(envelope(i:i+n-1))
    if avg>0 then
        ask_demod(i:i+n-1)= 1;
    else 
        ask_demod(i:i+n-1) = 0;
    end
    
end

subplot(3,1,1)
plot(t, data)
subplot(3,1,2)
plot(t, ask_mod)
subplot(3,1,3)
plot(t,ask_demod)


