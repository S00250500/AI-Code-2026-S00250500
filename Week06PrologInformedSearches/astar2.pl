% Load one search per session. Type run. to show the answer.
:- ensure_loaded('graph.pl').
search(S) :- astar(a,[[7,0,[a]]],S).

astar(Node,[[Fcost,Gcost,[Node|Path]]|_],[Fcost,Gcost,[Node|Path]]) :-
    goal(Node).

astar(Node,[[_OldFcost,Gcost,[Node|Path]]|Rest],Sol) :-
    findall([NewFcost,NewGcost,[Successor,Node|Path]],
          (   s(Node,Successor,Cost),h(Successor,H),
              NewGcost is Cost + Gcost,
              NewFcost is NewGcost + H),NewFringe),
    append(NewFringe,Rest,NewFrontier),
    sort(NewFrontier,[[NewFCost,NewGcost,[NewNode|PreviousNodes]]|Others]),
    display_frontier([[NewFCost,NewGcost,[NewNode|PreviousNodes]]|Others]),
    astar(NewNode,[[NewFCost,NewGcost,[NewNode|PreviousNodes]]|Others],Sol).

display_frontier([]) :- nl.
display_frontier([H|T]) :-
    write(H),write(' '),
    display_frontier(T).
