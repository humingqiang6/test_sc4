% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(сергей).
male(михаил).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(дарья).

% Родительские отношения
parent(иван, пётр).
parent(иван, анна).
parent(мария, пётр).
parent(мария, анна).
parent(пётр, сергей).
parent(пётр, екатерина).
parent(ольга, сергей).
parent(ольга, екатерина).
parent(андрей, михаил).
parent(дарья, михаил).

% Правила
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandfather(Grandfather, Grandchild) :- parent(Grandfather, X), parent(X, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- parent(Grandmother, X), parent(X, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).