:- initialization(main, main).

start(_, O):- O = 0.
append_num(N, I, O):- O is I*10+N.
times(N, I, O):- O is N*I.
divide(N, I, O):- 
  I == 0 -> O is 0; O is I//N.
from_to(From, To, I, O):- 
  number_string(I, Str),
  %split on the from
  atomic_list_concat(RemovedN, From, Str),
  %join on the to
  atomic_list_concat(RemovedN, To, OutN),
  atom_number(OutN, O).

oct(I, O):-
  format(string(P), "~8r", [I]),
  number_string(O, P).

bckspace(I, O):-
  I < 10
  -> O is 0
  ; O is I // 10.

ex_button(append_num(9)).
ex_button(times(9)).
ex_button(divide(2)).
ex_button(from_to(1, 9)).
ex_button(oct).
ex_button(bckspace).

button(from_to(1, 9)).
button(times(7)).
button(oct).
button(from_to(0, 9)).
button(append_num(3)).
button(bckspace).
button(times(9)).
button(divide(2)).
button(append_num(6)).

main :- solve2(button).

solve(Fact):-
  aggregate_all(sum(O), distinct(O,(
    between(1, 3, N),
    % create an empty list with up to 3 elements
    length(L, N),
    % fill the list with button facts
    maplist(Fact, L),
    foldl([X, Acc, NextAcc] >> call(X, Acc, NextAcc), L, 0, O)
  )), Result),
  writeln(Result).

:- table reach/2.
reach(_, 0).
reach(Fact, N):-
  reach(Fact, M),
  call(Fact, Press),
  call(Press, M, N),
  N >= 0,
  N =< 9999.

solve2(Fact):-
   aggregate_all(sum(N), distinct(N,reach(Fact, N)), Results),
   writeln("Done"),
   writeln(Results).
