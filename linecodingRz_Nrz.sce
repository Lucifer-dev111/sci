clc;
clear;
close;
bits = round(rand(1,10))
n = 50;
time = 0:1/n:10-1/n  // 500 sample

unipolar_nrz = zeros(1,length(time))
data = kron(bits, ones(1,n))
polar_nrz = zeros(1,length(time))
polar_rz = zeros(1,length(time))
unipolar_rz = zeros(1,length(time))

zero = zeros(1,length(time));

one = ones(1,n)
wow = [ones(1:n/2) , zeros(1:n/2)]

for i = 1:10
    unipolar_nrz((i-1)*n+1 :i*n) = one.*bits(i);
    unipolar_rz((i-1)*n+1: i*n)=  wow.*bits(i);
    polar_nrz((i-1)*n+1: i*n) = 2*one.*bits(i) -1;
    polar_rz((i-1)*n+1: i*n) = (2*one.*bits(i)-1).*wow;
    
end

subplot(5,1,1)
plot(time , data);
title("input bits");
subplot(5,1,2)
plot(time , unipolar_nrz);
title("unipolar,nrz");
subplot(5,1,3)
plot(time , unipolar_rz);
title("unipolar,rz");
subplot(5,1,4)
plot(time , polar_nrz).thickness = 2;
title("polar,nrz");
subplot(5,1,5)
plot(time , polar_rz);
title("polar,rz");



