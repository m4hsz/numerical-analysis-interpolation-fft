function z = recursao_FFT2_inv(y) %% y é vetor linha
    N = size(y,2);

    if N == 1
        z = y;
    else
        metade1 = y(1, 1:(N/2));
        metade2 = y(1, (N/2 +1):N);

        m = 0:(N/2 - 1);
        y0 = metade1 + metade2;
        y1 = (metade1 - metade2) .* exp(2i*pi*( m /N));

        Fy0 = recursao_FFT2_inv(y0);
        Fy1 = recursao_FFT2_inv(y1);

        z = zeros(1,N);
        z(1:2:N) = Fy0;
        z(2:2:N) = Fy1;
    end
end