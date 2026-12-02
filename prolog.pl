solve(Seat, Theme) :-
    Seat = [PW, PNi, PNa, PNu],
    permutation([0,1,2,3], Seat),
    PW =:= (PNa + 1) mod 4,
    PNu =:= (PNa + 2) mod 4,
    Theme = [TW, _, _, TNu],
    permutation([flora, sport, space, fauna], Theme),
    TW = fauna,
    TNu \= sport,
    nth0(I, Theme, space),
    nth0(I, Seat, PS),
    PNi =:= (PS - 1) mod 4.
answer :-
    findall(T, solve(_, T), Ts0),
    sort(Ts0, Ts),
    length(Ts, N),
    format("Количество решений: ~w~n", [N]),
    forall(member([W,Ni,Na,Nu], Ts),
        format("Волк: ~w~nНиф-Ниф: ~w~nНаф-Наф: ~w~nНуф-Нуф: ~w~n",
               [W,Ni,Na,Nu])).