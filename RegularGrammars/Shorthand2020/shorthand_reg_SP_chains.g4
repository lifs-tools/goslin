grammar shorthand_reg_SP_chains;


sp_chain_1                  : [0-9] sp_digit_1a;
sp_digit_1a                 : [0-9] sp_digit_1a | ':' sp_colon_1;
sp_colon_1                  : [0-9] sp_digit_1b;
sp_digit_1b                 : [0-9] sp_digit_1b | '/' sp_chain_2 | ';' sp_semicolon_1 | $;

sp_semicolon_1              : 'O' sp_oxygen_1;
sp_oxygen_1                 : [0-9] sp_oxygen_count_1 | '/' sp_chain_2 | $;
sp_oxygen_count_1           : [0-9] sp_oxygen_count_1 | '/' sp_chain_2 | $;

sp_chain_2                  : [0-9] sp_digit_2a;
sp_digit_2a                 : [0-9] sp_digit_2a | ':' sp_colon_2;
sp_colon_2                  : [0-9] sp_digit_2b;
sp_digit_2b                 : [0-9] sp_digit_2b | ';' sp_semicolon_2 | $;

sp_semicolon_2              : 'O' sp_oxygen_2;
sp_oxygen_2                 : [0-9] sp_oxygen_count_2 | $;
sp_oxygen_count_2           : [0-9] sp_oxygen_count_2 | $;

$                           : EOF;


// Basic Lexer Tokens
WHITESPACE                  : [ \t]+ -> skip ;
NEWLINE                     : [\r\n]+ -> skip ;
