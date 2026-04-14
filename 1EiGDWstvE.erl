-module(power).
-export([pow/2]).

%% Función recursiva para calcular la potencia: Base^Exponent
%% Caso base: cualquier número elevado a 0 es 1
pow(_Base, 0) ->
    1;
%% Caso recursivo: Base^Exponent = Base * Base^(Exponent-1)
pow(Base, Exponent) when Exponent > 0 ->
    Base * pow(Base, Exponent - 1).
