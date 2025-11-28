t = -10:0.001:10;
//r(t>=0) = t; doesnot support 
u = zeros(t);
u(t>=0) = 1;
r = t.*u;
plot(t,r);
xlabel('time')
ylabel('rt');
xtitle('ramp function')
