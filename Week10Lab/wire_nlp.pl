% Compact electrical DCG. Number agreement links the subject and copula.
:- ensure_loaded('words.pl').

sentence --> noun_phrase(Number), copula(Number), predicate_phrase(Number).

noun_phrase(singular) --> determiner, device.
noun_phrase(singular) --> [wire], wire_number.
noun_phrase(singular) --> determiner, [outside], [power].
noun_phrase(plural) --> [all], determiner, [wires].

predicate_phrase(_) --> [connected], [to], noun_phrase(singular).
predicate_phrase(plural) --> [good].
predicate_phrase(singular) --> [fused].

determiner --> [the].
device --> [plug].
device --> [socket].
wire_number --> [one].
wire_number --> [two].
copula(singular) --> [is].
copula(plural) --> [are].

wire_parse(Text) :- words(Text,Tokens), phrase(sentence,Tokens).
