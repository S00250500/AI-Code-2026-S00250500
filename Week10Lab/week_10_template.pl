:- ensure_loaded('words.pl').
:- dynamic known/1.

% =.. builds a term, e.g. [dog,fido] becomes dog(fido).
template([X,is,Article,Y],statement,Fact) :-
    subject_word(X), category(Article,Y), Fact =.. [Y,X].
template([X,Word],statement,Fact) :-
    subject_word(X), verb_form(Word,Base), Fact =.. [Base,X].
template([does,X,Base],question,Query) :-
    subject_word(X), verb_form(_,Base), Query =.. [Base,X].
template([is,X,Article,Y],question,Query) :-
    subject_word(X), category(Article,Y), Query =.. [Y,X].

note(Fact) :-
    (known(Fact) -> true ; assertz(known(Fact))),
    format('Stored ~q~n',[Fact]).

answer(Query) :-
    (known(Query) -> writeln('Yes.') ; writeln('Not known yet.')).

process(Tokens) :-
    ( template(Tokens,Kind,Term) ->
        (Kind == statement -> note(Term) ; answer(Term))
    ; writeln('I do not understand.') ).

ask_sentence(Text) :- words(Text,Tokens), process(Tokens).

% Reset before each demonstration so the initial questions are reproducible.
run :-
    retractall(known(_)), sentences(List),
    forall(member(Text,List),(format('~s -> ',[Text]),ask_sentence(Text))),
    writeln('Repeating the early questions after learning the facts'),
    ask_sentence("does fido sleep?"),
    ask_sentence("does tweety fly?").
