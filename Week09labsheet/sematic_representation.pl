prop(tom,is_a,cat).
prop(tom,is_coloured,ginger).
prop(tom,is_owned_by,john).
prop(tom,caught,bird).
prop(cat,sat_on,mat).
prop(cat,like,cream).
prop(cat,is_a,mammal).
prop(mammal,has,fur).
prop(mammal,is_a,animal).
prop(bird,is_a,animal).

is_a(X,Class) :- prop(X,is_a,Class).
is_a(X,Class) :- prop(X,is_a,Parent), is_a(Parent,Class).

caught_animal(Who,What) :-
    prop(Who,caught,What),
    is_a(What,animal).
caught_animal(Who) :- caught_animal(Who,_).
