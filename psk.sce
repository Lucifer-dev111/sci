clear;
clc;
bits = round(rand(1,10))
n = 50
amp =1
fc = 2
t = 0:1/n:10-1/n
data = kron(bits , ones(1,n))
carrier = amp*sin(2*%pi*fc*t)
psk_mod = amp*sin(2*%pi*fc*t+ %pi*data);

ref_carrier = amp*sin(2*%pi*fc*t)


product = psk_mod.* ref_carrier
psk_demod = zeros(1 , length(product)) 
for i = 1:n:length(product)
      if mean(product(i:i+n-1))>0 then
          psk_demod(i:i+n-1) = 0
      else
          psk_demod(i:i+n-1) = 1
      end
    
end

subplot(3,1,1)
plot(t , data)
subplot(3,1,2)
plot(t , psk_mod)
subplot(3,1,3)
plot(3,1,3)
plot(t , psk_demod)




