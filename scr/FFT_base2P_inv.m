function z = FFT_base2P_inv(y) %% y é vetor linha
    S = size(y,2);
    N = 2^nextpow2(S);
    y = [y, zeros(1, N-S )]; %padding

    z = recursao_FFT2_inv(y)*(1/N);
end