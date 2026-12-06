:- initialization(main, main).

append_num(N, I, O):- O is I*10+N.
times(N, I, O):- O is N*I.
divide(N, I, O):- 
  I == 0 -> O is 0; O is I//N,
  writeln(O).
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


main :- solve(button).

solve(Fact):-
  findall(O, distinct(O,(
    call(Fact, X), 
    call(X, 0, O)
  )), T1),
  findall(O, distinct(O,(
    call(Fact, X), 
    call(Fact, Y), 
    call(X, 0, O1),
    call(Y, O1, O)
  )), T2),
  findall(O, distinct(O,(
    call(Fact, X), 
    call(Fact, Y), 
    call(Fact, Z), 
    call(X, 0, O1),
    call(Y, O1, O2),
    call(Z, O2, O)
  )), T3),
  append([T1, T2, T3], OneList),
  aggregate_all(sum(X), distinct(X, member(X, OneList)), Result),

  writeln(Result).

