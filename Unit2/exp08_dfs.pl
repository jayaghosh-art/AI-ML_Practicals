% Exp 8: DFS on a state-space tree
child(a, b). child(a, c). child(b, d). child(b, e). child(c, f). child(c, g).

dfs(Goal, Goal, [Goal]).
dfs(Node, Goal, [Node|Path]) :- child(Node, Next), dfs(Next, Goal, Path).

traverse(N) :- format("~w ", [N]), forall(child(N, C), traverse(C)).

main :-
    write('DFS order: '), traverse(a), nl,
    dfs(a, f, P), format("Path a -> f: ~w~n", [P]).
