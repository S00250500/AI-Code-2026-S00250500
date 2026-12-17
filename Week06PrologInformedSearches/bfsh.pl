% Load one search per session. Type run. to show the answer.
:- ensure_loaded('graph.pl').
search(S) :- solveBestCostByH(a,S).

solveBestCostByH(Start,Sol) :-
    h(Start,H), bestCostHeuristic(Start,[[H,[Start]]],Sol).


bestCostHeuristic(Node,[[Hcost,[Node|Path]]|_],[Hcost,[Node|Path]]) :-
    goal(Node).

bestCostHeuristic(Node,[[_,[Node|Path]]|Rest],Sol) :-
    findall([NewCost,[Successor,Node|Path]],
          (   s(Node,Successor,_),h(Successor,NewCost)),NewFringe),
    append(NewFringe,Rest,NewFrontier),
    sort(NewFrontier,[[NewHcost,[NewNode|PreviousNodes]]|Others]),
    display_frontier([[NewHcost,[NewNode|PreviousNodes]]|Others]),
    bestCostHeuristic(NewNode,[[NewHcost,[NewNode|PreviousNodes]]|Others],Sol).

display_frontier([]) :- nl.
display_frontier([H|T]) :-
    write(H),write(' '),
    display_frontier(T).
