function resultado =  difdiv(M, ind1, n_ind_consec)
if n_ind_consec == 2 && M(1,ind1) == M(1,ind1+1)
    resultado = M(3,ind1);
elseif n_ind_consec == 2
    resultado = (M(2,ind1 + 1) - M(2,ind1))/ (M(1,ind1 + 1) - M(1, ind1));
else 
    resultado = (difdiv(M,ind1 + 1, n_ind_consec - 1) - difdiv(M,ind1, n_ind_consec - 1))/(M(1,ind1 + n_ind_consec - 1) - M(1, ind1));
end

%Criamos a função recursiva que nos dá as diferenças divididas entre n_ind_consec nós consecutivos
% que começam em ind1. A matriz M terá de ter, na primeira linha, os
% valores de t, na segunda os valores de y e na terceira, os valores de y'.
%  Como apenas vão ser relevantes as diferenças divididas entre nós 
% consecutivos para a construção do polinómio de Hermite, é apenas para 
% esse caso que construímos esta função. 
