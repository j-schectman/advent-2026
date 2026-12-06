:- use_module(library(assoc)).
:- use_module(library(apply)).
:- use_module("../../utils/read_file").
:- initialization(main, main).

main :- 
  read_lines("./days/two/example.txt", [Line, Out]>> (
  string_chars(Line, C),
  maplist([N, color(N, I)]>> color(N, I), C, Out)
), Lines),
  maplist(solve, Lines, Results),
  writeln(Results).

color(r, 0).
color(o, 1).
color(y, 2).
color(g, 3).
color(b, 4).
color(v, 5).

total_colors(6).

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

solve(Colors, D) :- 
  solve(Colors, 0, D).
solve([Color], Distance, N):- advance(Color, Distance, N).
solve([Start|Rest], Distance, N) :- 
  advance(Start, Distance, ND),
  solve(Rest, ND, N) .

advance(Color, D, N) :- 
  total_colors(T),
  CI is D mod T,
  color_from_index(CI, Current),
  distance_to(Current, Color, M),
  N is M + D.

