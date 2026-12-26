% Exp 6: Travel route recommendation
road(delhi, jaipur, 280).
road(delhi, agra, 230).
road(agra, jaipur, 240).
road(jaipur, ajmer, 135).
road(jaipur, udaipur, 395).
road(ajmer, udaipur, 270).

link(A, B, D) :- road(A, B, D) ; road(B, A, D).

route(From, To, Path, Dist) :- walk(From, To, [From], Path, Dist).
walk(To, To, Seen, Path, 0) :- reverse(Seen, Path).
walk(A, To, Seen, Path, D) :-
    A \== To, link(A, B, D1), \+ memberchk(B, Seen),
    walk(B, To, [B|Seen], Path, D2), D is D1 + D2.

best(From, To, Path, D) :-
    findall(Dist-P, route(From, To, P, Dist), L), sort(L, [D-Path|_]).

main :-
    forall(route(delhi, udaipur, P, D), format("~w = ~w km~n", [P, D])),
    best(delhi, udaipur, BP, BD),
    format("Recommended: ~w (~w km)~n", [BP, BD]).
