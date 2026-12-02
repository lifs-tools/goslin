grammar goslin_reg_SP_chains;

sp_chain_1                  : [0-9] sp_digit_1a | 'd' sp_ox_chain_1 | 'd-' sp_ox_chain_1 | 't' sp_ox_chain_1 | 't-' sp_ox_chain_1;
sp_digit_1a                 : [0-9] sp_digit_1a | ':' sp_colon_1;
sp_colon_1                  : [0-9] sp_digit_1b;
sp_digit_1b                 : [0-9] sp_digit_1b | ';' semicolon_a;

sp_ox_chain_1               : [0-9] sp_ox_digit_1a;
sp_ox_digit_1a              : [0-9] sp_ox_digit_1a | ':' sp_ox_colon_1;
sp_ox_colon_1               : [0-9] sp_ox_digit_1b;
sp_ox_digit_1b              : [0-9] sp_ox_digit_1b | '/' sp_chain_2 | '\\' sp_chain_2 | $;

sp_chain_2                  : [0-9] sp_digit_2a;
sp_digit_2a                 : [0-9] sp_digit_2a | ':' sp_colon_2;
sp_colon_2                  : [0-9] sp_digit_2b;
sp_digit_2b                 : [0-9] sp_digit_2b | ';' semicolon_b | $;


semicolon_a                 : [0-9] oxygen_count_a ;
oxygen_count_a              : [0-9] oxygen_count_a |'/' sp_chain_2 | '\\' sp_chain_2 | $;


semicolon_b                 : [0-9] oxygen_count_b ;
oxygen_count_b              : [0-9] oxygen_count_b | $;
$                           : EOF;


// Basic Lexer Tokens
WHITESPACE                  : [ \t]+ -> skip ;
NEWLINE                     : [\r\n]+ -> skip ;
