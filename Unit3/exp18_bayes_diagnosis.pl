% Exp 18: Bayes' theorem for diagnostic decisions
% test(Disease, Prior, Sensitivity, FalsePositiveRate)
test(covid,    0.05,  0.90, 0.02).
test(dengue,   0.02,  0.85, 0.05).
test(diabetes, 0.10,  0.92, 0.08).

posterior(D, P) :-
    test(D, Pr, Se, Fp), P is Se*Pr / (Se*Pr + Fp*(1-Pr)).

decision(P, 'treat / confirm urgently') :- P >= 0.5, !.
decision(_, 'do a confirmatory test').

main :-
    forall(posterior(D, P),
           ( decision(P, A), format("~w: P(disease|positive) = ~3f -> ~w~n", [D, P, A]) )).
