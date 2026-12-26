% Exp 11: Water Jug problem (4L and 3L jugs, goal: 2L in the 4L jug), BFS
move(s(_,Y), s(4,Y), 'fill 4L').
move(s(X,_), s(X,3), 'fill 3L').
move(s(_,Y), s(0,Y), 'empty 4L').
move(s(X,_), s(X,0), 'empty 3L').
move(s(X,Y), s(X1,Y1), 'pour 4L into 3L') :- T is min(X, 3-Y), X1 is X-T, Y1 is Y+T.
move(s(X,Y), s(X1,Y1), 'pour 3L into 4L') :- T is min(Y, 4-X), X1 is X+T, Y1 is Y-T.

solve(Path) :- bfs([[start-s(0,0)]], [s(0,0)], Rev), reverse(Rev, Path).

bfs([[A-s(2,Y)|T]|_], _, [A-s(2,Y)|T]) :- !.
bfs([[A-S|T]|Q], Seen, R) :-
    findall(N-M, (move(S, N, M), \+ memberchk(N, Seen)), L0),
    sort(1, @<, L0, L),
    findall([M-N,A-S|T], member(N-M, L), Ps),
    findall(N, member(N-_, L), Ns),
    append(Q, Ps, Q1), append(Seen, Ns, Seen1),
    bfs(Q1, Seen1, R).

main :-
    solve(P),
    forall(member(Action-s(X,Y), P), format("~w~t~20|(~w, ~w)~n", [Action, X, Y])).
