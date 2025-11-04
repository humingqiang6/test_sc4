% Definindo a regra recursiva para cálculo de fatorial em Prolog

% Caso base: o fatorial de 0 é 1
fatorial(0, 1).

% Caso recursivo: o fatorial de N é N vezes o fatorial de (N-1)
fatorial(N, Resultado) :-
    N > 0,
    N1 is N - 1,
    fatorial(N1, ResultadoParcial),
    Resultado is N * ResultadoParcial.