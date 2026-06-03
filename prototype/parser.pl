% Grammar for expressions
expr(X) --> term(X).
expr(add(X, Y)) --> term(X), "add", expr(Y).
expr(sub(X, Y)) --> term(X), "sub", expr(Y).
% Add multiplication, division, and other operators as per syntax

term(X) --> [X], { number(X) }.
term(bool(X)) --> bool(X).
bool(true) --> [true].
bool(false) --> [false].

% Grammar for assignment
assign(assign(Var, Value)) --> ["play"], [Var], "=", expr(Value), ";".

% Grammar for print (release)
print(print(Value)) --> ["release"], expr(Value), ";".

% Main block
main --> ["that_way"], statements, ["in_the_end"], [0].

% Statement sequence
statements --> statement, statements.
statements --> [].

% Single statement
statement --> assign(_).
statement --> print(_).
statement --> main.
