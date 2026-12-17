max_to_move( a).
max_to_move( d).
max_to_move( e).
max_to_move( f).
max_to_move( g).


min_to_move( b).
min_to_move( c).

min_to_move( i).
min_to_move( j).
min_to_move( k).
min_to_move( l).
min_to_move( m).
min_to_move( n).
min_to_move( o).
min_to_move( p).

staticval( i, 8).
staticval( j, 6).
staticval( k, 7).
staticval( l, 5).
staticval( m, 4).
staticval( n, 3).
staticval( o, 9).
staticval( p, 2).

moves( a, [b,c]).
moves( b, [d,e]).
moves( c, [f,g]).
moves( d, [i,j]).
moves( e, [k,l]).
moves( f, [m,n]).
moves( g, [o,p]).

% The alpha-beta algorithm

% Start outside the entire range of terminal utilities.
solve(Start,BestMove,BestValue) :-
    setof(V,Terminal^staticval(Terminal,V),Values),
    min_list(Values,Low), max_list(Values,High),
    Alpha is Low - 1, Beta is High + 1,
    alphabeta(Start,Alpha,Beta,BestMove,BestValue).

alphabeta( Pos, Alpha, Beta, GoodPos, Val)  :-
  moves( Pos, PosList), !,
  boundedbest( PosList, Alpha, Beta, GoodPos, Val);
  (   staticval( Pos, Val),
  write(staticval( Pos, Val)),nl).                              
boundedbest( [Pos | PosList], Alpha, Beta, GoodPos, GoodVal)  :-
  format('Before: ~w\t~w\t~w\t~w\t~w\t~w\n',[Pos,PosList,Alpha,Beta,GoodPos,GoodVal]),
  alphabeta( Pos, Alpha, Beta, _, Val),
  goodenough( PosList, Alpha, Beta, Pos, Val, GoodPos, GoodVal),
  format('After : ~w\t~w\t~w\t~w\t~w\t~w\n',[Pos,PosList,Alpha,Beta,GoodPos,GoodVal]).


goodenough( [], _, _, Pos, Val, Pos, Val)  :-  !.    

goodenough( _, Alpha, Beta, Pos, Val, Pos, Val)  :-
  min_to_move( Pos), Val > Beta, !                   
  ;
  max_to_move( Pos), Val < Alpha, !.                 

goodenough( PosList, Alpha, Beta, Pos, Val, GoodPos, GoodVal)  :-
  newbounds( Alpha, Beta, Pos, Val, NewAlpha, NewBeta),    % Refine bounds
  boundedbest( PosList, NewAlpha, NewBeta, Pos1, Val1),
  betterof( Pos, Val, Pos1, Val1, GoodPos, GoodVal).


newbounds( Alpha, Beta, Pos, Val, Val, Beta)  :-
  min_to_move( Pos), Val > Alpha, !.                 
newbounds( Alpha, Beta, Pos, Val, Alpha,Val)  :-
   max_to_move( Pos), Val < Beta, !.                 
newbounds( Alpha, Beta, _, _, Alpha, Beta).          

betterof( Pos, Val, _, Val1, Pos, Val)  :-        
  min_to_move( Pos), Val > Val1, !
  ;
  max_to_move( Pos), Val < Val1, !.

betterof( _, _, Pos1, Val1, Pos1, Val1).             