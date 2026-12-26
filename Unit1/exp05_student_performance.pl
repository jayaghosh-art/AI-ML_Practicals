% Exp 5: Rule-based student performance analysis
marks(ravi, 92).
marks(priya, 78).
marks(aman, 35).
marks(neha, 88).
marks(karan, 55).

category(S, topper)  :- marks(S, M), M >= 85.
category(S, average) :- marks(S, M), M >= 40, M < 85.
category(S, fail)    :- marks(S, M), M < 40.

main :- forall(category(S, C), format("~w: ~w~n", [S, C])).
