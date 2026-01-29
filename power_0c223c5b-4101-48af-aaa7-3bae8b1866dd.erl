-module(power_0c223c5b-4101-48af-aaa7-3bae8b1866dd).
-export([power/2]).

%% Función recursiva para calcular potencia
%% power(Base, Exponente) -> Base^Exponente

power(_Base, 0) ->
    1;
power(Base, 1) ->
    Base;
power(Base, Exponente) when Exponente > 0 ->
    Base * power(Base, Exponente - 1);
power(Base, Exponente) when Exponente < 0 ->
    1 / power(Base, -Exponente).
