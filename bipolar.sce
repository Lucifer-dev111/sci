clc ; 
clear 

bits = round(rand(1,10))
n = 50;
t = 0:1/n:10-1/n

data = kron(bits , ones(1,n))
bipolar_nrz = zeros(1,length(t))
bipolar_rz = zeros(1,length(t))

last_polarity = 1;

for i=1:10
    start = (i-1)*n+1;
    mid = start+(n/2-1)
    stop = i*n
    
    
    if bits(i) == 1 then
        bipolar_nrz(start:stop) = last_polarity;
        bipolar_rz(start:mid) = last_polarity
        bipolar_rz(mid+1:stop) = 0
        last_polarity = -last_polarity;
    else
        bipolar_nrz(start:stop) = 0;
        bipolar_rz(start:stop) = 0
    end
end

subplot(3,1,1)
plot(t , data)
subplot(3,1,2)
plot(t, bipolar_nrz)
subplot(3,1,3)
plot(t,bipolar_rz)



