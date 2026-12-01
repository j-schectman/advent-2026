:- use_module(library(assoc)).
:- use_module(library(apply)).
:- use_module("../../utils/read_file").
:- initialization(main, main).

main :- 
  writeln("hello world"),
  read_lines("./days/one/input.txt", number_string, Lines),
  count_numbers(Lines, Counted),
  sort(2, @>=, Counted, Sorted),
  length(FThree, 3),
  length(LThree, 3),
  append(FThree, _, Sorted),
  append(_, LThree, Sorted),
  foldl([X-_, CA, A] >> (A is CA * X), FThree, 1, AnswerPT1),
  foldl([X-_, CA, A] >> (A is CA * X), LThree, 1, AnswerPT2),
  writeln(AnswerPT1),
  writeln(AnswerPT2).

better :-
  writeln("hello world"),
  read_lines("./days/one/input.txt", number_string, Lines),
  findall(X-C, aggregate(count, member(X, Lines), C), Counted),
  sort(2, @>=, Counted, Sorted),
  length(FThree, 3),
  length(LThree, 3),
  append(FThree, _, Sorted),
  append(_, LThree, Sorted),
  foldl([X-_, CA, A] >> (A is CA * X), FThree, 1, AnswerPT1),
  foldl([X-_, CA, A] >> (A is CA * X), LThree, 1, AnswerPT2),
  writeln(AnswerPT1),
  writeln(AnswerPT2).

count_numbers(Numbers, CountedList) :-
  empty_assoc(D),
  foldl(update_num, Numbers, D, Out),
  assoc_to_list(Out, CountedList).

update_num(Num, NumDict, Acc) :- 
  (get_assoc(Num, NumDict, CurCount) 
  -> Count is CurCount + 1 
  ; Count = 1),
    put_assoc(Num, NumDict, Count, Acc).
