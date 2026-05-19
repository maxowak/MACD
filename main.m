clc
clearvars
close all
format long g
%% 
dataSize = 1000;
NTDOYhistory = readtable("NTDOY_history.csv","TrimNonNumeric",true);
data = flip(table2array(NTDOYhistory(1:dataSize,"Close_Last")));
%%
for i = 1:dataSize
    macd(i) = EMA(12,data,i)-EMA(26,data,i);
    signal(i) = EMA(9,macd,i);
end
%% 
tiledlayout(2,1)
nexttile
plot(1:dataSize,signal)
hold on
plot(1:dataSize,macd)
grid on
title("NTDOY MACD")
xlabel("Day")
ylabel("Indicator")
legend("Signal","MACD")
%% 
nexttile
plot(1:dataSize,data)
grid on
title("NTDOY history")
xlabel("Day")
ylabel("value")
%% 
startUpCapital = 1000;
currentCapital = startUpCapital;
numberOfShares = 0;
buyingHistory = [];
sellingHistory = [];
preBuyingCapital = currentCapital;
for i = 2:dataSize
    if macd(i) >= signal(i) && macd(i-1) < signal(i-1)
        preBuyingCapital = currentCapital;
        numberOfShares = floor(currentCapital/data(i));
        currentCapital = currentCapital-numberOfShares*data(i);
        buyingHistory = [buyingHistory [numberOfShares; i]];
    end
    if macd(i) <= signal(i) && macd(i-1) > signal(i-1)
        currentCapital = currentCapital+numberOfShares*data(i);
        numberOfShares = 0;
        sellingHistory = [sellingHistory [currentCapital-preBuyingCapital; i]];
    end
end
finalCapital = currentCapital + numberOfShares * data(dataSize);
profit = finalCapital - startUpCapital;
percentage = profit/startUpCapital*100;
finalCapital