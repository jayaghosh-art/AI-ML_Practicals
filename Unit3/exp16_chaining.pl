% Exp 16: Forward and backward chaining on a semantic network
:- dynamic fact/1.
fact(isa(tweety, canary)).
fact(ako(canary, bird)).
fact(ako(bird, animal)).

rule(isa(X, Z), [isa(X, Y), ako(Y, Z)]).
rule(has(X, wings), [isa(X, bird)]).
rule(can(X, breathe), [isa(X, animal)]).

% Forward chaining: fire rules until nothing new appears
forward :-
    rule(Head, Body), all_facts(Body), \+ fact(Head), !,
    assertz(fact(Head)), format("Derived: ~w~n", [Head]), forward.
forward.
all_facts([]).
all_facts([H|T]) :- fact(H), all_facts(T).

% Backward chaining: start from the goal
prove(G) :- fact(G).
prove(G) :- rule(G, Body), maplist(prove, Body).

main :-
    ( prove(can(tweety, breathe)) -> writeln('Backward: tweety can breathe') ; writeln('Backward: not proved') ),
    writeln('Forward chaining:'), forward.
