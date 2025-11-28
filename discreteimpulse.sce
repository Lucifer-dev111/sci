N = 21;
n = -10:1:10;
x = zeros(n);
x(n==0) =1;
plot2d3(n,x);
xlabel("n");
ylabel("mag")
xtitle("discrete impulse")
xgrid()
