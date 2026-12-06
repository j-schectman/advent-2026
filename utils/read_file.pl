:- module(read_file, [read_lines/3]).

read_lines(File, Goal, Lines) :-
    setup_call_cleanup(
        open(File, read, In),
        map_lines(In, Goal, Lines),
        close(In)).

map_lines(In, Goal, Lines) :-
    read_line_to_string(In, Line),
    (   Line == end_of_file
    ->  Lines = []
    ;   call(Goal, Line, Outline),
        Lines = [Outline|Rest],
        map_lines(In, Goal, Rest)
    ).
