t = -10 :0.001:10;

u(t>=0) = 1;

plot(t,u ,'linewidth' , 2);
xlabel('time');
ylabel('u(t)')
title('unit step function')
xgrid()
