:- consult('lexer.pl').
:- consult('parser.pl').

% Entry point
compile(File) :-
    open(File, read, Stream),
    read_stream_to_codes(Stream, Code),
    tokenize(Code, Tokens),
    phrase(main, Tokens),
    close(Stream),
    writeln("Compilation successful!").
