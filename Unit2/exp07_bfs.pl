% Exp 7: BFS shortest path (fewest edges)
edge(a, b). edge(a, c). edge(b, d). edge(c, d). edge(c, e). edge(d, f). edge(e, f).
link(X, Y) :- edge(X, Y) ; edge(Y, X).

bfs(Start, Goal, Path) :- search([[Start]], Goal, [Start], Rev), reverse(Rev, Path).

search([[Goal|T]|_], Goal, _, [Goal|T]) :- !.
search([[N|T]|Queue], Goal, Seen, Result) :-
    findall(X, (link(N, X), \+ memberchk(X, Seen)), Found),
    sort(Found, Next),
    findall([X,N|T], member(X, Next), Paths),
    append(Queue, Paths, Queue1),
    append(Seen, Next, Seen1),
    search(Queue1, Goal, Seen1, Result).

main :- bfs(a, f, P), format("Shortest path a -> f: ~w~n", [P]).
