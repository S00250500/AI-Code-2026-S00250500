% Load one search per session. Type run. to show the answer.
:- ensure_loaded('graph.pl').
search(S) :- solveBestCostByG(a,S).

solveBestCostByG(Start,Sol) :-
    bestCost(Start,[[0,[Start]]],Sol).

bestCost(Node,[[Gcost,[Node|Path]]|_],[Gcost,[Node|Path]]) :-
    goal(Node).

bestCost(Node,[[Gcost,[Node|Path]]|Rest],Sol) :-
    /*
    findall([NewCost,[Successor,Node|Path]],
          ( s(Node,Successor,Cost),NewCost is Gcost + Cost),NewFringe),
          */

    bagof([NewCost,[Successor,Node|Path]],
          Successor^Cost^(s(Node,Successor,Cost),NewCost is Gcost +
          Cost),NewFringe),

    append(NewFringe,Rest,NewFrontier),
    sort(NewFrontier,[[NewGcost,[NewNode|PreviousNodes]]|Others]),
    display_frontier([[NewGcost,[NewNode|PreviousNodes]]|Others]),
    bestCost(NewNode,[[NewGcost,[NewNode|PreviousNodes]]|Others],Sol).

% Discard current top node as bagof has failed
bestCost(_,[_,[Gcost,[NextNode|Path]]|Rest],Sol) :-
    display_frontier([[Gcost,[NextNode|Path]]|Rest]),
    bestCost(NextNode,[[Gcost,[NextNode|Path]]|Rest],Sol).

display_frontier([]) :- nl.
display_frontier([H|T]) :-
    write(H),write(' '),
    display_frontier(T).
