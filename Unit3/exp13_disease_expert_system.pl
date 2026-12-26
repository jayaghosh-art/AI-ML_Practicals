% Exp 13: Rule-based disease diagnosis (educational only)
symptoms(ravi,  [fever, cough, body_ache, fatigue]).
symptoms(priya, [sneezing, runny_nose, sore_throat]).
symptoms(aman,  [fever, chills, sweating, headache]).

% IF all these symptoms THEN this disease
rule(flu,     [fever, cough, body_ache]).
rule(cold,    [sneezing, runny_nose]).
rule(malaria, [fever, chills, sweating]).

diagnose(P, D) :- symptoms(P, S), rule(D, Need), subset(Need, S).

main :-
    forall(symptoms(P, _),
           ( findall(D, diagnose(P, D), L), format("~w: ~w~n", [P, L]) )).
