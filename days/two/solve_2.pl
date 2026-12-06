:- use_module(library(assoc)).
:- use_module(library(apply)).
:- use_module("../../utils/read_file").
:- initialization(main, main).

color(r, 0).
color(o, 1).
color(y, 2).
color(g, 3).
color(b, 4).
color(v, 5).

total_colors(6).

main :- 
  read_lines("./days/two/input.txt", [Line, Out]>> (
  string_chars(Line, C),
  maplist([N, color(N, I)]>> color(N, I), C, Out)
), Lines),
  maplist(solve2, Lines, Results),
  writeln(Results).

solve(Colors, D) :- 
  solve(Colors, 0, D).
solve([Color], Distance, N):- advance(Color, Distance, N).
solve([Start|Rest], Distance, N) :- 
  advance(Start, Distance, ND),
  solve(Rest, ND, N) .

compare_colors(O, color(_, I1), color(_, I2)):- compare(O, I1, I2).

is_color_ahead(C1, C2):- compare_colors(>, C1, C2).

color_from_index(I, color(C, I)):- color(C,I).

distance_to(C, C, 6).
distance_to(C, C2, O) :-
  is_color_ahead(C, C2),
  total_colors(T),
  C = color(_, Ci),
  C2 = color(_, C2i),
  O is T - (Ci - C2i).
distance_to(C, C2, O) :-
  \+ is_color_ahead(C, C2),
  C = color(_, Ci),
  C2 = color(_, C2i),
  O is C2i - Ci.

advance(Color, D, N) :- 
  total_colors(T),
  CI is D mod T,
  color_from_index(CI, Current),
  distance_to(Current, Color, M),
  N is M + D.

solve2(Colors, FinalScore):-
  get_counts(Colors, F),
  get_membs(Colors, UniqueColors),
  best_distance_score(UniqueColors, Sorted, Distance),
  foldl([S, Acc, NewO]>> (
    memberchk(S-V, F),
    NewO is Acc + (V - 1) * 6
  ), Sorted, 0, AccDist), 
  FinalScore is Distance + AccDist.

get_membs(Colors, Out):- sort(Colors, Out).

get_counts(Colors, ColorCounts):-
  msort(Colors, S),
  clumped(S, ColorCounts).

best_distance_score(UniqueNumbs, Sorted, Distance):-
  aggregate_all(
   max(S, P),
   (permutation(UniqueNumbs, P), solve(P, S)), 
     max(Distance, Sorted)).
