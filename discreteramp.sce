N =21 
n = -10:1:10;
u = zeros(n);
u(n>=0) = 1;

r = n.*u;

plot2d3(n,r);
