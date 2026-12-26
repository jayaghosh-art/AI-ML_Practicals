% Exp 9: Hill climbing to maximise f(x) = -(x-3)^2 + 10
f(X, Y) :- Y is -((X - 3) * (X - 3)) + 10.

climb(X, Step, X) :- Step < 0.001, !.
climb(X, Step, Best) :-
    f(X, V), L is X - Step, R is X + Step, f(L, VL), f(R, VR),
    (   VR > V, VR >= VL -> climb(R, Step, Best)
    ;   VL > V           -> climb(L, Step, Best)
    ;   Half is Step / 2, climb(X, Half, Best) ).

main :-
    climb(-5.0, 1.0, X), f(X, Y),
    format("Maximum near x = ~4f, f(x) = ~4f~n", [X, Y]).
