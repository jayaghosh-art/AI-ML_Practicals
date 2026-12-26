% Exp 4: College timetable knowledge base
% class(Day, Time, Subject, Faculty, Room)
class(monday,  '09:00', ai,      sharma, r101).
class(monday,  '10:00', dbms,    mehta,  r102).
class(tuesday, '09:00', python,  iyer,   lab1).
class(tuesday, '11:00', ai,      sharma, r101).
class(wednesday,'10:00', maths,  khan,   r103).

teaches(F, S) :- distinct(F-S, class(_, _, S, F, _)).
room_of(S, R) :- distinct(S-R, class(_, _, S, _, R)).

main :-
    forall(teaches(F, S), format("~w teaches ~w~n", [F, S])),
    forall(room_of(ai, R), format("AI is held in ~w~n", [R])),
    writeln('Monday schedule:'),
    forall(class(monday, T, S, F, R), format("  ~w ~w (~w, ~w)~n", [T, S, F, R])).
