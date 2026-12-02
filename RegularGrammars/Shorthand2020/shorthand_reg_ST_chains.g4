grammar shorthand_reg_ST_chains;

st_chain_1                      : $;

se_chain_1                      : '/' se_chain_2 | [0-9] se_digit_2a;
se_chain_2                      : [0-9] se_digit_2a;
se_digit_2a                     : [0-9] se_digit_2a | ':' se_colon_2;
se_colon_2                      : [0-9] se_digit_2b;
se_digit_2b                     : [0-9] se_digit_2b |';' semicolon | $;


semicolon                       : 'O' oxygen;
oxygen                          : [0-9] oxygen_count | $;
oxygen_count                    : [0-9] oxygen_count | $;
$                               : EOF;


// Basic Lexer Tokens
WHITESPACE                      : [ \t]+ -> skip ;
NEWLINE                         : [\r\n]+ -> skip ;
