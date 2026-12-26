function [H, dH] = avaliar_newton(a, z, x)
p= ones(size(x));
dp = zeros(size(x));
H= a(1)*ones(size(x));
dH = zeros(size(x));
for i= 2:length(a)
    dp= dp.*(x- z(i-1))+ p;
    p= p.*(x- z(i-1));
    H= H+ a(i)*p;
    dH= dH+ a(i)*dp;
end
end

% Calcula os valores do polinómio de Hermite H em quaisquer pontos x que lhe passe
% H(x)= a1+ a2(x-z1)+ a3(x-z1)(x-z2)+...+a16 Prod (m=1 até 15) de (x-zm)=
% = Sum (i=1 até 16) de (ai * wi(x)) com w1=1 e wi= Prod (m=1 até i-1) de (x- zm)
% p: guarda o valor atual de wi(x) onde wi= w_{i-1}(x-z_{i-1})
% H acumula a soma: H= H+ a(i)*p
% dp: guarda wi'(x) onde wi'(x)= w_{i-1}'(x-z_{i-1})+ w_{i-1})
% dH: acumula H'(x)