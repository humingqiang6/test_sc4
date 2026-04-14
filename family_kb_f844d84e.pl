% База фактов Prolog о семье

% Мужские персонажи (male)
male(alexander).    % Александр
male(ivan).         % Иван
male(petr).         % Пётр
male(dmitry).       % Дмитрий
male(sergey).       % Сергей

% Женские персонажи (female)
female(maria).      % Мария
female(elena).      % Елена
female(olga).       % Ольга
female(natasha).    % Наталья
female(anna).       % Анна

% Родительские отношения: parent(родитель, ребёнок)
parent(alexander, ivan).
parent(alexander, petro).
parent(maria, ivan).
parent(maria, petro).
parent(ivan, dmitry).
parent(ivan, natasha).
parent(elena, dmitry).
parent(elena, natasha).
parent(petro, sergey).
parent(olga, sergey).

% Отношения между супругами: married(муж, жена)
married(alexander, maria).
married(ivan, elena).
married(petro, olga).

% Правила вывода отношений

% Отец: father(Отец, Ребёнок)
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

% Мать: mother(Мать, Ребёнок)
mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

% Супруг: spouse(Супруг1, Супруг2)
spouse(X, Y) :- married(X, Y).
spouse(X, Y) :- married(Y, X).

% Сын: son(Сын, Родитель)
son(Son, Parent) :-
    male(Son),
    parent(Parent, Son).

% Дочь: daughter(Дочь, Родитель)
daughter(Daughter, Parent) :-
    female(Daughter),
    parent(Parent, Daughter).

% Брат: brother(Брат, Человек)
brother(Brother, Person) :-
    male(Brother),
    parent(Parent, Brother),
    parent(Parent, Person),
    Brother \= Person.

% Сестра: sister(Сестра, Человек)
sister(Sister, Person) :-
    female(Sister),
    parent(Parent, Sister),
    parent(Parent, Person),
    Sister \= Person.

% Дедушка: grandfather(Дедушка, Внук)
grandfather(Grandfather, Grandchild) :-
    father(Grandfather, Parent),
    parent(Parent, Grandchild).

% Бабушка: grandmother(Бабушка, Внук)
grandmother(Grandmother, Grandchild) :-
    mother(Grandmother, Parent),
    parent(Parent, Grandchild).

% Дядя: uncle(Дядя, Племянник)
uncle(Uncle, NephewOrNiece) :-
    brother(Uncle, Parent),
    parent(Parent, NephewOrNiece).

% Тётя: aunt(Тётя, Племянник)
aunt(Aunt, NephewOrNiece) :-
    sister(Aunt, Parent),
    parent(Parent, NephewOrNiece).
