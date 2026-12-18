:- ensure_loaded('wire_nlp.pl').

electrical_examples([
    "The plug is connected to the socket",
    "The socket is connected to wire one",
    "Wire one is connected to the outside power.",
    "All the wires are good",
    "Wire one is connected to wire two",
    "The plug is fused"
]).

parse(Text) :- wire_parse(Text).
show_electrical(Text) :-
    (parse(Text) -> Result = accepted ; Result = rejected),
    format('~w  ~s~n',[Result,Text]).

run :-
    electrical_examples(List), maplist(show_electrical,List),
    writeln('Extra negative tests'),
    maplist(show_electrical,["All the wires is good","The plug are fused",
                              "Wire one is connected wire two"]).
