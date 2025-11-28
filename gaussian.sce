mu =0;
sigma = 1;

x = -5:0.01:5

y = (1/(sigma *sqrt(2*%pi)))*exp(-((x-mu).^2)/(2*sigma.^2));
plot(x,y);
