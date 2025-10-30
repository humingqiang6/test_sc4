% Prolog rules for grandparent-grandchild relationships

% Define parent relationships (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent rule
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Define grandfather rule
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Define grandmother rule
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Define gender (example facts)
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Additional helper rules
% Find all grandchildren of a person
grandchildren(X, Z) :- grandparent(X, Z).

% Find all grandparents of a person
% This requires inverse relationships
grandparent_of_child(X, Z) :- parent(Y, Z), parent(X, Y).