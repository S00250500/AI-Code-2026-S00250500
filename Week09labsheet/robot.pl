:- use_module(library(pce)).
:- dynamic cell/3.

reset_grid :-
    retractall(cell(_,_,_)),
    forall((between(1,5,R),between(1,5,C)),
           (initial(R,C,Colour),assertz(cell(R,C,Colour)))).

initial(1,1,red) :- !.
initial(5,5,gold) :- !.
initial(R,C,green) :- memberchk([R,C],[[1,2],[2,2],[3,2],[4,2]]), !.
initial(R,C,red) :- 0 is (R+C) mod 2, !.
initial(_,_,blue).

set_cell(R,C,Colour) :-
    integer(R), integer(C), cell(R,C,_),
    [R,C] \= [1,1], [R,C] \= [5,5],
    memberchk(Colour,[red,green,blue]),
    retractall(cell(R,C,_)), assertz(cell(R,C,Colour)).

% Try east, south, west, north. cell/3 rejects off-grid positions.
step([R,C],[X,Y]) :-
    member([DR,DC],[[0,1],[1,0],[0,-1],[-1,0]]),
    X is R+DR, Y is C+DC, cell(X,Y,_).

allowed(normal,_).
allowed(safe,[R,C]) :- cell(R,C,Colour), Colour \= green.

% The path doubles as the list of visited positions on this branch.
dfs([5,5],Seen,_,[[5,5]|Seen]).
dfs(Current,Seen,Mode,Path) :-
    Current \= [5,5],
    step(Current,Next),
    allowed(Mode,Next),
    \+ memberchk(Next,[Current|Seen]),
    dfs(Next,[Current|Seen],Mode,Path).

route(Mode,Path) :-
    memberchk(Mode,[normal,safe]),
    once(dfs([1,1],[],Mode,Backwards)),
    reverse(Backwards,Path).

run :-
    reset_grid,
    new(W,picture('Week 9 - DFS robot')),
    send(W,size,size(450,530)),
    new(D,dialog),
    send(D,below,W),
    send(D,append,button('Normal DFS',message(@prolog,show_route,W,normal))),
    send(D,append,button('Avoid green',message(@prolog,show_route,W,safe))),
    send(D,append,button('Reset',message(@prolog,restart_grid,W))),
    draw_grid(W), send(W,open).

restart_grid(W) :- reset_grid, draw_grid(W).

draw_grid(W) :-
    send(W,clear),
    forall(cell(R,C,Colour),draw_cell(W,R,C,Colour)),
    status_line(W,'Click a square to change colour. Start and goal are fixed.').

status_line(W,Text) :-
    send(W,display,text(Text),point(8,462)).

draw_cell(W,R,C,Colour) :-
    X is (C-1)*90, Y is (R-1)*90,
    new(Box,box(90,90)),
    send(Box,fill_pattern,colour(Colour)),
    send(W,display,Box,point(X,Y)),
    format(atom(Name),'R~dC~d',[R,C]),
    new(Label,text(Name)),
    (Colour == blue -> send(Label,colour,white) ; true),
    CX is X+45, CY is Y+32,
    send(W,display,Label,point(X,Y)), send(Label,center,point(CX,CY)),
    send(Box,recogniser,click_gesture(left,'',single,message(@prolog,cycle_cell,W,R,C))),
    send(Label,recogniser,click_gesture(left,'',single,message(@prolog,cycle_cell,W,R,C))).

next_colour(red,green).
next_colour(green,blue).
next_colour(blue,red).
cycle_cell(W,R,C) :-
    (cell(R,C,Old), next_colour(Old,New), set_cell(R,C,New)
     -> draw_grid(W) ; true).

show_route(W,Mode) :-
    draw_grid(W),
    (route(Mode,Path) ->
        writeln(Path), animate(W,Path,1),
        send(W,display,text('Goal reached.'),point(8,490))
    ;   writeln('No route available.'),
        send(W,display,text('No route. Change a green square or reset.'),point(8,490))).

% Add one numbered white marker at a time. Leave the colours visible.
animate(_,[],_).
animate(W,[[R,C]|Rest],N) :-
    X is (C-1)*90+33, Y is (R-1)*90+50,
    new(Dot,circle(24)), send(Dot,fill_pattern,colour(white)),
    send(W,display,Dot,point(X,Y)),
    atom_number(Text,N), new(Label,text(Text)),
    CX is X+12, CY is Y+12,
    send(W,display,Label,point(X,Y)), send(Label,center,point(CX,CY)),
    send(@display,synchronise), sleep(0.35),
    Next is N+1, animate(W,Rest,Next).
