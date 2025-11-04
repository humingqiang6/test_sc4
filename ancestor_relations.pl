% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系：X是Y的祖先，如果X是Y的直接父亲，或者X是Y的父的父亲的祖先
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义男性和女性的基本事实
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% 祖孙关系：X是Z的祖父母（祖父或祖母）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 曾祖父母关系
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).