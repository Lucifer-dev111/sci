clc ;
clear;
bits = round(rand(1,10))
n = 50;
t = 0:1/n : 10-1/n

data = kron(bits, ones(1,n))
man = zeros(1, length(t))

for i = 1:10
    start = (i-1)*n +1
    mid = start+(n/2-1)
    stop = i*n
    
    if bits(i)==0 then 
        man(start:mid) = -1;
        man(mid+1:stop) = 1
    else
        man(start:mid) = 1;
        man(mid+1:stop) = -1;
    end
end

subplot(2,1,1)
plot(t,data)
subplot(2,1,2)
plot(t , man).thickness = 2
