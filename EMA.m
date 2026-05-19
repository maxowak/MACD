function ema = EMA(N,data,index)
    numerator = data(index);
    denominator = 1;
    alpha = 2/(N+1);
    for i = 1:N
        if index-i >= 1
            numerator = numerator + ((1-alpha)^i * data(index-i));
            denominator = denominator + (1-alpha)^i;
        end
    end
    ema = numerator/denominator;
end