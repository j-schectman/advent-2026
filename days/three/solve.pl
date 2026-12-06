:- initialization(main, main).

main :- 
  read_file_to_string("./days/three/input.txt", Text, []),
  atomic_list_concat(Sections, '\n\n', Text),
  maplist([T, Out]>> (
    atomic_list_concat(R, '\n', T),
    maplist(string_chars, R, Out)
  ), Sections, CharLists),
  maplist(solve2, CharLists, Results),
  writeln(Results).

solve(Grid, Result):-
  retractall(cell(_, _, _)),
  build_facts(Grid),
  get_squares(Result).

solve2(Grid, Result):-
  solve(Grid, R1),
  get_rotated(R2),
  Result is R1 + R2.

get_squares(Squares):-
  aggregate_all(count, 
         ( cell(A, B, '#'),
           cell(C, D, '#'),
           cell(A, D, '#'),
           cell(C, B, '#'),
           A < C, B < D,
           abs(A - C) =:= abs(B - D) ),
         Squares).

get_rotated(Squares):-
  aggregate_all(count, 
         (
           cell(A, B, '#'),
           cell(C, D, '#'),
           A < C, B < D,
           A_step is C - A,
           B_step is D - B,
           Nx1 is C + B_step,
           Ny1 is D - A_step,
           Nx2 is Nx1 - A_step,
           Ny2 is Ny1 - B_step,
           cell(Nx1, Ny1, '#'),
           cell(Nx2, Ny2, '#')
          ),
         Squares).

build_facts(Grid):-
  forall((nth0(Y, Grid, Row), 
          nth0(X, Row, V)),(
          assertz(cell(X, Y, V)))
        ).

