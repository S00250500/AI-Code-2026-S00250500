:- ensure_loaded('tokenize.pl').

words(Text,Tokens) :-
    normalize_space(string(Clean),Text),
    ( string_concat(Stem,"?",Clean) -> Body = Stem
    ; string_concat(Stem,".",Clean) -> Body = Stem
    ; Body = Clean ),
    normalize_space(string(Trimmed),Body),
    get_tokens(Trimmed,Tokens).

sentences(["fido is a dog","tweety is a bird","socrates is a man",
           "lassie is a collie","tom is an artist","does fido sleep?",
           "does tweety fly?","fido sleeps","tweety flies",
           "socrates thinks","water boils","does socrates think?",
           "does water boil?"]).

subject_word(fido).
subject_word(tweety).
subject_word(socrates).
subject_word(lassie).
subject_word(tom).
subject_word(water).

category(a,dog).
category(a,bird).
category(a,man).
category(a,collie).
category(an,artist).

% Third-person singular, then the base form used after does.
verb_form(sleeps,sleep).
verb_form(flies,fly).
verb_form(thinks,think).
verb_form(boils,boil).
