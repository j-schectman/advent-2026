:- initialization(main, main).

main :- 
  read_file_to_string("./days/four/input.txt", Text, []),
  string_lines(Text, Lines),
  maplist(string_chars, Lines, CharLists),
  solve2(CharLists).

solve2(Targets):-
  append(Targets, OneString),
  get_min(OneString, Result),
  writeln(Result).

solve(Targets):-
  maplist(get_min, Targets, Results),
  aggregate_all(sum(X), member(X, Results), Out),
  writeln(Out).

wild('?', _).
wild(A, A):- A \== '?'.

get_min(Target, N):-
  maplist(wild, Target, WildCarded),
  length(WildCarded, TLen),
  once((
    between(1, TLen, N),
    length(Instructions, N),
    append(Instructions, _, WildCarded),
    barcode_printer(Instructions, WildCarded)
  )).

barcode_printer(Instructions, Target):-
  length(Target, TL),
  length(Instructions, IL),
  Copies is TL // IL,
  Partial is TL mod IL,
  length(Dupes, Copies),
  maplist(=(Instructions), Dupes),
  append(Dupes, O),
  length(Front, Partial),
  append(Front, _, O),
  append(O, Front, Final),
  Final = Target.
