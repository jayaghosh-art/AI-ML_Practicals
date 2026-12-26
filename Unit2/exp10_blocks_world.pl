% Exp 10: Blocks World representation and stacking validation
% A state is a list of on(Block, Support); Support is a block or table.
block(a). block(b). block(c).

clear(B, State) :- block(B), \+ memberchk(on(_, B), State).

grounded(table, _, _).
grounded(B, State, Seen) :-
    \+ memberchk(B, Seen), memberchk(on(B, S), State), grounded(S, State, [B|Seen]).

one_support(B, State) :- findall(S, member(on(B, S), State), [_]).
at_most_one_on(B, State) :- findall(T, member(on(T, B), State), Ts), length(Ts, N), N =< 1.

valid(State) :-
    forall(block(B), one_support(B, State)),
    forall(block(B), at_most_one_on(B, State)),
    forall(block(B), grounded(B, State, [])).      % no cycles

check(State) :-
    ( valid(State) -> R = valid ; R = invalid ), format("~w -> ~w~n", [State, R]).

main :-
    S = [on(a,b), on(b,table), on(c,table)],
    check(S),
    forall(clear(B, S), format("clear(~w)~n", [B])),
    check([on(a,b), on(b,a), on(c,table)]),
    check([on(a,c), on(b,c), on(c,table)]).
