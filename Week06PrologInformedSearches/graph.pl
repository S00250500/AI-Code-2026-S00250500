s(a,b,5).
s(a,c,5).
s(b,d,5).
s(b,e,2).
s(e,c,2).
s(e,g,3).
s(c,f,2).
s(c,g,5).
s(f,g,1).

h(a,7).
h(b,3).
h(c,4).
h(d,2).
h(e,3).
h(f,2).
h(g,0).
goal(g).

% Add the edge costs along a forward path.
path_cost([_],0).
path_cost([From,To|Rest],Total) :-
    s(From,To,Cost),
    path_cost([To|Rest],Remaining),
    Total is Cost + Remaining.

% Each search stores its current node at the front of the path.
run :-
    once(search(Result)),
    last(Result,Backwards),
    reverse(Backwards,Path),
    path_cost(Path,Cost),
    writeln(result(Result)), writeln(path(Path)), writeln(cost(Cost)).
