grammar LipidMaps_reg_ST_chains;


st_chain_1                      : $;

se_chain_1                      : '(' se_chain_2;
se_chain_2                      : [0-9] se_digit_2a;
se_digit_2a                     : [0-9] se_digit_2a | ':' se_colon_2;
se_colon_2                      : [0-9] se_digit_2b;
se_digit_2b                     : [0-9] se_digit_2b | ';' semicolon | ')' bracket_end;


semicolon                       : [0-9] oxygen_count;
oxygen_count                    : [0-9] oxygen_count | ')' bracket_end;

bracket_end                     : $;
$                               : EOF;

// Basic Lexer Tokens
WHITESPACE                      : [ \t]+ -> skip ;
NEWLINE                         : [\r\n]+ -> skip ;
