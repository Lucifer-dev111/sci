N = 21;
n= -10:1:10;
x = zeros(1,N);
x(n>=0) =1;
plot2d3(n,x);
xtitle('discrete time');
xgrid();
