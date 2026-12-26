% Exp 14: Elective course advisory expert system
student(ravi,  [ai, data],        [python, maths]).
student(priya, [web, design],     [javascript]).
student(aman,  [security],        [networking]).

% course(Name, Interest, RequiredSkill)
course('Machine Learning', ai,       python).
course('Data Analytics',   data,     maths).
course('Web Development',  web,      javascript).
course('UI/UX Design',     design,   sketching).
course('Cyber Security',   security, networking).

recommend(S, C) :-
    student(S, Interests, Skills), course(C, I, K),
    memberchk(I, Interests), memberchk(K, Skills).

main :-
    forall(student(S, _, _),
           ( findall(C, recommend(S, C), L), format("~w: ~w~n", [S, L]) )).
