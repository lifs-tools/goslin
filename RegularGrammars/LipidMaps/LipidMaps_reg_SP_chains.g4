grammar LipidMaps_reg_SP_chains;

sp_chain_1                  : [0-9] sp_digit_1a | '(' sp_chain_1_bracket | 'm' sp_digit_1a_count | 'd' sp_digit_1a_count | 't' sp_digit_1a_count;
sp_digit_1a_count           : [0-9] sp_digit_1a;
sp_digit_1a                 : [0-9] sp_digit_1a | ':' sp_colon_1;
sp_colon_1                  : [0-9] sp_digit_1b;
sp_digit_1b                 : [0-9] sp_digit_1b | '/' sp_chain_2 | '\\' sp_chain_2 | $;
sp_chain_2                  : [0-9] sp_digit_2a;
sp_digit_2a                 : [0-9] sp_digit_2a | ':' sp_colon_2;
sp_colon_2                  : [0-9] sp_digit_2b;
sp_digit_2b                 : [0-9] sp_digit_2b | ';' semicolon | $;

sp_chain_1_bracket                  : [0-9] sp_digit_1a_bracket | 'm' sp_digit_1a_count_bracket | 'd' sp_digit_1a_count_bracket | 't' sp_digit_1a_count_bracket;
sp_digit_1a_count_bracket           : [0-9] sp_digit_1a_bracket;
sp_digit_1a_bracket                 : [0-9] sp_digit_1a_bracket | ':' sp_colon_1_bracket;
sp_colon_1_bracket                  : [0-9] sp_digit_1b_bracket;
sp_digit_1b_bracket                 : [0-9] sp_digit_1b_bracket | '/' sp_chain_2_bracket | '\\' sp_chain_2_bracket | ')' bracket_end;
sp_chain_2_bracket                  : [0-9] sp_digit_2a_bracket;
sp_digit_2a_bracket                 : [0-9] sp_digit_2a_bracket | ':' sp_colon_2_bracket;
sp_colon_2_bracket                  : [0-9] sp_digit_2b_bracket;
sp_digit_2b_bracket                 : [0-9] sp_digit_2b_bracket | ';' semicolon_bracket | ')' bracket_end;

bracket_end                 : $; 

semicolon                   : [0-9] oxygen_count;
oxygen_count                : [0-9] oxygen_count | $;

semicolon_bracket           : [0-9] oxygen_count_bracket;
oxygen_count_bracket        : [0-9] oxygen_count_bracket | ')' bracket_end;
$                           : EOF;


// Basic Lexer Tokens
WHITESPACE                  : [ \t]+ -> skip ;
NEWLINE                     : [\r\n]+ -> skip ;

/* separators */
ROB                         : '(';
RCB                         : ')'; 

























