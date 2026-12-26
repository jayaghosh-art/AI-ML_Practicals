% Exp 15: Resolution and unification
% Theory: add the NEGATION of the goal to the clauses in CNF, then resolve
% complementary literals until the empty clause [] appears (proof by refutation).
% KB: All men are mortal. Socrates is a man.  Prove: Socrates is mortal.
clause_of(c1, [neg(man(X)), mortal(X)]).
clause_of(c2, [man(socrates)]).

negate(neg(A), A) :- !.
negate(A, neg(A)).

% Linear resolution: resolve each literal with a clause until none remain
refute([], _) :- !, writeln('Empty clause derived: theorem proved.').
refute([L|Rest], Depth) :-
    Depth > 0, negate(L, N),
    clause_of(Name, C), select(M, C, Others), unify_with_occurs_check(M, N),
    append(Others, Rest, New), D1 is Depth - 1,
    format("Resolve ~p with ~w -> ~p~n", [L, Name, New]),
    refute(New, D1).

main :-
    negate(mortal(socrates), Start),
    ( refute([Start], 10) -> true ; writeln('Cannot prove.') ).
