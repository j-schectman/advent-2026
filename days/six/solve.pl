:- initialization(main, main).

:- dynamic edge/2.
node('1', point(47,30)).
node('2', point(29,59)).
node('3', point(56,35)).

:- table path/2.
path(A, B):- edge(A, B).
path(A, B):- path(A, C), edge(C, B).

:- table w_path(_,_, min).
w_path(A, B, L):- edge(A,B), L = 1.
w_path(A, B, L):- w_path(A, C, L1), edge(C, B), L is L1 + 1.

:- table neighbors/2.
neighbors(A, NList):-
  bagof(N, edge(A, N), List),
  sort(List, NList).

add_rules(Line):-
  atomic_list_concat([Node |[ ConnectionsString |_]], '-', Line),
  atomic_list_concat(Connections, ',', ConnectionsString),
  forall(member(C, Connections), (
    \+ edge(Node,C),
    \+ edge(C, Node),
    assertz(edge(Node, C)),
    assertz(edge(C, Node))
  )).

main :- 
  read_file_to_string("./days/six/input.txt", Text, []),
  string_lines(Text, Lines),
  forall(member(X, Lines), add_rules(X)),
  solve().

solve():-
  findall(X, (length(L, 4), neighbors(X, L)), Bag),
  sort(Bag, Sorted),
  peel(Sorted, Result),
  writeln(Result).

peel([Answer], Result):- Answer = Result.
peel(Start, Result):-
  findall(X, (
     length(L, 4),
     neighbors(X, L),
     sort(L, SL),
     subset(SL, Start)
   ), Bag),
   peel(Bag, Result).

 solve2():-
   empty_assoc(Map),
   put_assoc('1')
   put_assoc('2')
   put_assoc('3')

fill(Map, [Node|Stack]):-

