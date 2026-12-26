function[v]=silenciador(y,M)

%phi(t)=a0+aicosit+bisinit

%esta função recebe uma matriz (2,N) tal que
%a primeira linha são os coeficientes dos cossenos
%a segunda são os coeficientes dos senos

%ela remove as amplitudes baixas, verificando se os ambos coeficientes são
%menores que M

n= size(y,2);

v=y;


for i=1:n
    if (( abs(y(1,i))< M ) && (abs(y(2,i)) < M  ))
        v(1,i)=0;
        v(2,i)=0;
    end
end

end