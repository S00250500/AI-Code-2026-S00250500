% Each location is [Row,Column,Items]. Rows and columns start at 1.
createBoard(N, Board) :-
    integer(N), N > 0,
    findall([R,C,[]], (between(1,N,R), between(1,N,C)), Board).

% Split the board at the selected square and rebuild just that entry.
place(Item,R,C,Board,NewBoard) :-
    append(Before, [[R,C,Items]|After], Board),
    append(Items, [Item], Updated),
    append(Before, [[R,C,Updated]|After], NewBoard).

place_items([],_,_,Board,Board).
place_items([Item|Rest],R,C,Board,Result) :-
    place(Item,R,C,Board,Next),
    place_items(Rest,R,C,Next,Result).

% A location must be on the board, and exactly one coordinate changes by 1.
adjacent(R,C,Board,Neighbours) :-
    member([R,C,_],Board),
    findall([X,Y,Items],
            (member([X,Y,Items],Board), abs(X-R)+abs(Y-C) =:= 1),
            Neighbours).

% Measure displayed text so longer item names also fit.
cell_text(Items,Text) :- format(atom(Text),'~w',[Items]).
print_board(Board) :-
    last(Board,[N,N,_]),
    findall(L,(member([_,_,I],Board),cell_text(I,T),atom_length(T,L)),Lengths),
    max_list(Lengths,Width),
    print_cells(Board,N,Width).

print_cells([],_,_).
print_cells([[_,C,Items]|Rest],N,Width) :-
    cell_text(Items,Text), atom_length(Text,L),
    Spaces is Width-L,
    format('| ~a',[Text]), tab(Spaces), write(' '),
    (C =:= N -> writeln('|') ; true),
    print_cells(Rest,N,Width).

demo :-
    createBoard(3,B0),
    place_items([key,coin,map],2,2,B0,B1),
    place(robot,1,2,B1,B2),
    place(box,3,3,B2,Board),
    print_board(Board),
    adjacent(2,2,Board,Neighbours),
    writeln(Neighbours).
