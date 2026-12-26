function [Y] = FFT_base3inv(y)

%esta função utiliza o mesmo algoritmo mas desta vez calcula a
%transformação discreta inversa


n=length(y);

if n==1

    Y=y;

    return 
end

yk0=y(1:3:n);

yk1=y(2:3:n);

yk2=y(3:3:n);


YK0=FFT_base3inv(yk0);

YK1=FFT_base3inv(yk1);

YK2=FFT_base3inv(yk2);


Y=zeros(1,n);

%Importante! O sinal na exponencial é positivo!
C=exp(2i*pi/3);

D=exp(4i*pi/3);


W = exp(2i*pi*(0:(n/3)-1)/n);

YK1= W.*YK1;

YK2= (W.^2).*YK2;

for j=1:n/3

    Y(j)= (YK0(1,j) + YK1(1,j) + YK2(1,j));

    Y(j+(n/3)) = (YK0(1,j)+ C*YK1(1,j) +D*YK2(1,j)); 

    Y(j+(2*n/3)) = ( YK0(1,j)+ D*YK1(1,j) +C*YK2(1,j)) ;
end



