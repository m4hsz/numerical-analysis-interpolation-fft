function [c] = sinalizador(Fy,N,T)

%esta função constroí o sinal real a partir da DFT de y quando T=0


if T==0
    c=zeros(2,N);

    c(1,:)= (2)*real(Fy);

    c(2,:) = (-2)*imag(Fy);

    c(1, 1) = real(Fy(1));

    c(2, 1) = 0;

%Quando T!=0, ela recebe os coeficientes do sinal e transforma os de volta
%a sua forma complexa.

else
    c =zeros(1,N);

    c(1)=Fy(1,1);


    K = (N-1)/2; % O nosso N é impar

    for s = 1:K
            c(s+1) = (1/2) * (Fy(1, s+1) - 1i*Fy(2, s+1));

            c(N-s+1) = conj(c(s+1));%propriedade da TFD
    end          
end



end
