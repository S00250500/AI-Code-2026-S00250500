% DCG based on parser2.pl. Each rule consumes words from the input.
:- ensure_loaded('words.pl').

sentence --> subject, [is], noun_phrase.
sentence --> subject, singular_verb.
sentence --> [does], subject, base_verb.

subject --> [X], {subject_word(X)}.
noun_phrase --> [Article,Noun], {category(Article,Noun)}.
singular_verb --> [Word], {verb_form(Word,_)}.
base_verb --> [Word], {verb_form(_,Word)}.

% phrase/2 requires the whole list to be consumed.
parse(Text) :- words(Text,Tokens), phrase(sentence,Tokens).

show_parse(Text) :-
    (parse(Text) -> Result = accepted ; Result = rejected),
    format('~w  ~s~n',[Result,Text]).

run :-
    sentences(List), maplist(show_parse,List),
    writeln('Extra negative tests'),
    maplist(show_parse,["does fido sleeps?","tom is a artist",
                        "water boil","tweety flies away"]).
