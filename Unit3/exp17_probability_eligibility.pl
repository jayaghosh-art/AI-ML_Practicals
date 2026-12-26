% Exp 17: Prior, conditional, posterior probability + eligibility checker
prior(disease, 0.01).
likelihood(pos, disease, 0.95).
likelihood(pos, healthy, 0.05).

posterior(P) :-
    prior(disease, D), likelihood(pos, disease, S), likelihood(pos, healthy, F),
    E is S*D + F*(1-D), P is S*D/E.

person(ravi, 22, graduate).
person(priya, 17, school).
person(aman, 19, school).

eligible(N, voting)     :- person(N, A, _), A >= 18.
eligible(N, driving)    :- person(N, A, _), A >= 18.
eligible(N, employment) :- person(N, A, graduate), A >= 21.

main :-
    prior(disease, D), likelihood(pos, disease, S), posterior(P),
    format("Prior P(D) = ~w~nConditional P(+|D) = ~w~nPosterior P(D|+) = ~4f~n", [D, S, P]),
    forall(person(N, _, _),
           ( findall(E, eligible(N, E), L), format("~w eligible for: ~w~n", [N, L]) )).
