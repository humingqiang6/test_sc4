% Prolog predicate to check if a number is even
% Usage: is_even(Number) succeeds if Number is even, fails otherwise

is_even(X) :-
    X mod 2 =:= 0.

% Alternative implementation using integer division
% is_even(X) :-
%     Y is X // 2,
%     X =:= Y * 2.
