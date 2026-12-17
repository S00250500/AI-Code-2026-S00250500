:- dynamic has_part/2, isa/2.
has_part(report,[author(_),topic(_),dday(_),length(_)]).
has_part(progress_report,[author(project_leader(T,_)),topic(T),dday(_),length(2)]).
has_part(technical_report,[author(project_leader(T,_)),topic(T),dday(_),length(30)]).
isa(progress_report,report).
isa(technical_report,report).

project_leader('Nano technology transfer','Martha Rother').

getDefaultLength(Type,L) :-
    isa(Type,report), has_part(Type,[_,_,_,length(L)]).

getDefaultDueDate(Date) :-
    get_time(Time), stamp_date_time(Time,Local,local),
    date_time_value(month,Local,Month),
    (Month =< 4 -> Date = 'June 30' ; Date = 'Sept. 30').

fill_frame(Type,Name,Author,Topic,Date,Pages) :-
    atom(Type), atom(Name), atom(Topic),
    Name \= report, \+ isa(Name,report),
    project_leader(Topic,Author),
    getDefaultLength(Type,Pages),
    getDefaultDueDate(Date).

% Replace an existing instance with the same name when running again.
make_frame(Type,Name,Topic) :-
    fill_frame(Type,Name,Author,Topic,Date,Pages),
    retractall(isa(Name,_)), retractall(has_part(Name,_)),
    assertz(isa(Name,Type)),
    assertz(has_part(Name,[author(Author),topic(Topic),dday(Date),length(Pages)])),
    format('Dear ~a, your report on ~a is due by ~a (~d pages).~n',
           [Author,Topic,Date,Pages]).

frame_test :-
    make_frame(technical_report,nano_report,'Nano technology transfer'),
    has_part(nano_report,Slots), writeln(Slots).
