function [a, Q, z] = hermite_newton(t, y, d)
n = length(t);
z = zeros(1, 2*n);
% Matriz para a tabela de diferenças divididas
Q = zeros(2*n, 2*n);
% Preencher as duas primeiras colunas (Valores da função e derivadas)
for i = 1:n
    % Cada nó exige duas condições
    z(2*i-1)= t(i);
    z(2*i)= t(i);
    % Coluna 1: Apenas yi
    Q(2*i-1, 1)=y(i);
    Q(2*i, 1)=y(i);
    % Para nós repetidos usamos a derivada direta (d_i) porque f[ti,ti]=di
    Q(2*i, 2) = d(i);
    % Para nós distintos usamos a diferença dividida normal
    if i ~= 1
        Q(2*i-1, 2) = (Q(2*i-1,1) - Q(2*i-2,1))/(z(2*i-1) - z(2*i-2));
    end
end
% Preencher o resto da tabela (Da coluna 3 até 16):
for j= 3:2*n
    for i= j:2*n
        Q(i,j)= (Q(i,j-1) - Q(i-1,j-1))/(z(i) - z(i-j+1));
    end
end
% Coeficientes do polinómio correspondem à diagonal principal da matriz Q
a= diag(Q);
end
