:- use_module(library(assoc)).
:- use_module(library(apply)).
:- use_module("../../utils/read_file").
:- initialization(main, main).

main :- 
  writeln("hello world"),
  read_lines("./days/one/input.txt", number_string, Lines),
  count_numbers(Lines, Counted),
  part_1(Counted, PT1),
  part_2(Counted, PT2),
  writeln(PT1),
  writeln(PT2).

part_1(Counted, Out) :- 
  sort(2, @>=, Counted, Sorted),
  length(FThree, 3),
  append(FThree, _, Sorted),
  foldl([X-_, CA, A] >> (A is CA * X), FThree, 1, Out).

part_2(Counted, Out) :-
  sort(2, @=<, Counted, Sorted),
  length(FThree, 3),
  append(FThree, _, Sorted),
  foldl([X-_, CA, A] >> (A is CA * X), FThree, 1, Out).

count_numbers(Numbers, CountedList) :-
  empty_assoc(D),
  foldl(update_num, Numbers, D, Out),
  assoc_to_list(Out, CountedList).

update_num(Num, NumDict, Acc) :- 
  (get_assoc(Num, NumDict, CurCount) 
  -> Count is CurCount + 1 
  ; Count = 1),
    put_assoc(Num, NumDict, Count, Acc).
