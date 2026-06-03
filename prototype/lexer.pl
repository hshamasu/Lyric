tokenize([], []).
tokenize([Word|Rest], [Token|Tokens]) :-
    match_token(Word, Token),
    tokenize(Rest, Tokens).

match_token("true", bool(true)).
match_token("false", bool(false)).
match_token("yeah", op(and)).
match_token("nah", op(or)).
match_token("uh_uh", op(not)).
match_token("release", print).
match_token("play", assign).
match_token("that_way", main_block).
match_token("in_the_end", end_block).
match_token("listen", call).
% Add more tokens as per your language syntax
