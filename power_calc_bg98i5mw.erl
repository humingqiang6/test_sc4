-module(power_calc).

-export([pow/2]).

% Recursive function to calculate Base^Exp
pow(_Base, 0) ->
    1;
pow(Base, Exp) when Exp > 0 ->
    Base * pow(Base, Exp - 1);
pow(Base, Exp) when Exp < 0 ->
    1 / pow(Base, -Exp).
