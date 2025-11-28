t = -1:0.0001:1 ; // vector 
delta = zeros(t);
delta(abs(t) <0.00001) =1000;

plot(t , delta);

xlabel("time(t)");
ylabel("delta function");
title("hello");
xgrid();
