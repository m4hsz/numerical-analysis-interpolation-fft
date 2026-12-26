function[B] = findM(c)

%esta função simplesmente encontra o máximo das normas dos coeficientes
%para obter o valor de M

v=abs(c(1,:) + c(2,:)*1i);

B=max(v);


end