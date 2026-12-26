% Exp 12: Tic-Tac-Toe agent using minimax with alpha-beta pruning
% Board: list of 9 cells, e = empty. x moves first.
line(B, P) :-
    member([I,J,K], [[1,2,3],[4,5,6],[7,8,9],[1,4,7],[2,5,8],[3,6,9],[1,5,9],[3,5,7]]),
    nth1(I, B, A), nth1(J, B, C), nth1(K, B, D),
    A \== e, A == C, C == D, P = A.

other(x, o). other(o, x).

move(B, P, I, New) :- nth1(I, B, e, Rest), nth1(I, New, P, Rest).

% Score from the point of view of player P, who is to move
score(B, P, _, _, S) :- other(P, O), line(B, O), !, S = -1.
score(B, _, _, _, 0) :- \+ memberchk(e, B), !.
score(B, P, A, Beta, S) :- best(B, P, A, Beta, _, S).

best(B, P, A, Beta, Move, S) :-
    findall(I-N, move(B, P, I, N), [F|Ms]),
    pick([F|Ms], P, A, Beta, none, Move, S).

pick([], _, A, _, M, M, A).
pick([I-N|T], P, A, Beta, M0, M, S) :-
    other(P, O), NA is -Beta, NB is -A,
    score(N, O, NA, NB, V0), V is -V0,
    (   V > A -> A1 = V, M1 = I ; A1 = A, M1 = M0 ),
    (   A1 >= Beta -> M = M1, S = A1 ; pick(T, P, A1, Beta, M1, M, S) ).

show([A,B,C,D,E,F,G,H,I]) :-
    format("~w ~w ~w~n~w ~w ~w~n~w ~w ~w~n~n", [A,B,C,D,E,F,G,H,I]).

play(B, _) :- line(B, W), !, format("~w wins~n", [W]).
play(B, _) :- \+ memberchk(e, B), !, writeln('Draw').
play(B, P) :-
    best(B, P, -2, 2, M, _), ( M == none -> move(B, P, _, N) ; move(B, P, M, N) ), !,
    show(N), other(P, O), play(N, O).

% The agent plays against itself; perfect play ends in a draw
main :- play([e,e,e,e,e,e,e,e,e], x).
