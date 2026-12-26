function [Y] = FFT_base3(y)

 %esta função recebe um vetor y e devolve a transformação de fourier discreta desse vetor


%A transformação é feita a partir do algoritmo recursivo da FFT, sendo este
%modificado para acomodar o comprimento do vetor y
%sendo este uma potência de 3.


%Caso base
n=length(y);

if n==1

    Y=y;

    return 
end



%separação das entradas conforme mod 3 (lembrar que no matlab os indices
%começam no 1, nós consideramos na tfd que começam no 0)

yk0=y(1:3:n);

yk1=y(2:3:n);

yk2=y(3:3:n);


%Recursão 
YK0=FFT_base3(yk0);

YK1=FFT_base3(yk1);

YK2=FFT_base3(yk2);


%Construção de Fy através das Fy de menor tamanho
Y=zeros(1,n);

%Coeficientes para os Yk não divisíveis por 3
C=exp(-2i*pi/3);

D=exp(-4i*pi/3);

W = exp(-2i*pi*(0:(n/3)-1)/n);

YK1= W.*YK1;

YK2= (W.^2).*YK2;

for j=1:n/3

    Y(j)= YK0(j) + YK1(j) + YK2(j);

    Y(j+(n/3)) = YK0(j)+ C*YK1(j) +D*YK2(j);

    Y(j+(2*n/3)) =  YK0(j)+ D*YK1(j) +C*YK2(j) ;
end




end
