% Exp 1: Student-Course knowledge base (facts, predicates, clauses, goals)
student(ravi).
student(priya).
student(aman).
course(ai).
course(dbms).
course(python).

enrolled(ravi, ai).
enrolled(ravi, dbms).
enrolled(priya, ai).
enrolled(aman, python).

classmates(X, Y) :- enrolled(X, C), enrolled(Y, C), X @< Y.

% Goals
main :-
    forall(enrolled(S, C), format("~w is enrolled in ~w~n", [S, C])),
    findall(S, enrolled(S, ai), L), format("AI students: ~w~n", [L]),
    forall(classmates(X, Y), format("Classmates: ~w and ~w~n", [X, Y])).
