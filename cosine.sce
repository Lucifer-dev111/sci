A = 5;
N = 50;
n = 0:N-1;
f = 2;
fs = 50;
y = A*cos(2*%pi*f/fs*n + %pi/4);
plot2d3(n,y);





