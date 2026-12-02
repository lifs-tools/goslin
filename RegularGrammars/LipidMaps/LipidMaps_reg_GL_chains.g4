grammar LipidMaps_reg_GL_chains;

mg_chain_1                  : [0-9] mg_digit_1a | '(' mg_chain_1_bracket | 'O-' mg_ether_1 | 'P-' mg_ether_1;
mg_digit_1a                 : [0-9] mg_digit_1a | ':' mg_colon_1;
mg_colon_1                  : [0-9] mg_digit_1b;
mg_digit_1b                 : [0-9] mg_digit_1b | '/' mg_chain_2 | '\\' mg_chain_2 | '_' mg_underscore_chain_2 | '-' mg_underscore_chain_2 | ';' semicolon_mg_1 | $;
mg_chain_2                  : [0-9] mg_digit_2a | 'O-' mg_ether_2 | 'P-' mg_ether_2;
mg_digit_2a                 : [0-9] mg_digit_2a | ':' mg_colon_2;
mg_colon_2                  : [0-9] mg_digit_2b;
mg_digit_2b                 : [0-9] mg_digit_2b | '/' mg_chain_3 | '\\' mg_chain_3 | ';' semicolon_mg_2;
mg_chain_3                  : [0-9] mg_digit_3a | 'O-' mg_ether_3 | 'P-' mg_ether_3;
mg_digit_3a                 : [0-9] mg_digit_3a | ':' mg_colon_3;
mg_colon_3                  : [0-9] mg_digit_3b;
mg_digit_3b                 : [0-9] mg_digit_3b | ';' semicolon_end | $;
mg_underscore_chain_2             : [0-9] mg_underscore_digit_2a | 'O-' mg_underscore_ether_2 | 'P-' mg_underscore_ether_2;
mg_underscore_digit_2a            : [0-9] mg_underscore_digit_2a | ':' mg_underscore_colon_2;
mg_underscore_colon_2             : [0-9] mg_underscore_digit_2b;
mg_underscore_digit_2b            : [0-9] mg_underscore_digit_2b | '_' mg_underscore_chain_3 | '-' mg_underscore_chain_3 | ';' semicolon_underscore_mg_2 ;
mg_underscore_chain_3             : [0-9] mg_underscore_digit_3a | 'O-' mg_underscore_ether_3 | 'P-' mg_underscore_ether_3;
mg_underscore_digit_3a            : [0-9] mg_underscore_digit_3a | ':' mg_underscore_colon_3;
mg_underscore_colon_3             : [0-9] mg_underscore_digit_3b;
mg_underscore_digit_3b            : [0-9] mg_underscore_digit_3b | ';' semicolon_end | $;

mg_chain_1_bracket                  : [0-9] mg_digit_1a_bracket | 'O-' mg_ether_1_bracket | 'P-' mg_ether_1_bracket;
mg_digit_1a_bracket                 : [0-9] mg_digit_1a_bracket | ':' mg_colon_1_bracket;
mg_colon_1_bracket                  : [0-9] mg_digit_1b_bracket;
mg_digit_1b_bracket                 : [0-9] mg_digit_1b_bracket | '/' mg_chain_2_bracket  | '\\' mg_chain_2_bracket  | '_' mg_underscore_chain_2_bracket  | '-' mg_underscore_chain_2_bracket | ';' semicolon_mg_1_bracket | ')' bracket_end;
mg_chain_2_bracket                  : [0-9] mg_digit_2a_bracket | 'O-' mg_ether_2_bracket | 'P-' mg_ether_2_bracket;
mg_digit_2a_bracket                 : [0-9] mg_digit_2a_bracket | ':' mg_colon_2_bracket;
mg_colon_2_bracket                  : [0-9] mg_digit_2b_bracket;
mg_digit_2b_bracket                 : [0-9] mg_digit_2b_bracket | '/' mg_chain_3_bracket | '\\' mg_chain_3_bracket | ';' semicolon_mg_2_bracket;
mg_chain_3_bracket                  : [0-9] mg_digit_3a_bracket | 'O-' mg_ether_3_bracket | 'P-' mg_ether_3_bracket;
mg_digit_3a_bracket                 : [0-9] mg_digit_3a_bracket | ':' mg_colon_3_bracket;
mg_colon_3_bracket                  : [0-9] mg_digit_3b_bracket;
mg_digit_3b_bracket                 : [0-9] mg_digit_3b_bracket | ';' semicolon_end_bracket | ')' bracket_end;
mg_underscore_chain_2_bracket             : [0-9] mg_underscore_digit_2a_bracket | 'O-' mg_underscore_ether_2_bracket | 'P-' mg_underscore_ether_2_bracket;
mg_underscore_digit_2a_bracket            : [0-9] mg_underscore_digit_2a_bracket | ':' mg_underscore_colon_2_bracket;
mg_underscore_colon_2_bracket             : [0-9] mg_underscore_digit_2b_bracket;
mg_underscore_digit_2b_bracket            : [0-9] mg_underscore_digit_2b_bracket | '_' mg_underscore_chain_3_bracket | '-' mg_underscore_chain_3_bracket | ';' semicolon_underscore_mg_2_bracket ;
mg_underscore_chain_3_bracket             : [0-9] mg_underscore_digit_3a_bracket | 'O-' mg_underscore_ether_3_bracket | 'P-' mg_underscore_ether_3_bracket;
mg_underscore_digit_3a_bracket            : [0-9] mg_underscore_digit_3a_bracket | ':' mg_underscore_colon_3_bracket;
mg_underscore_colon_3_bracket             : [0-9] mg_underscore_digit_3b_bracket;
mg_underscore_digit_3b_bracket            : [0-9] mg_underscore_digit_3b_bracket | ';' semicolon_end_bracket | ')' bracket_end;


dg_chain_1                  : [0-9] dg_digit_1a | '(' dg_chain_1_bracket | 'O-' dg_ether_1 | 'P-' dg_ether_1;
dg_digit_1a                 : [0-9] dg_digit_1a | ':' dg_colon_1;
dg_colon_1                  : [0-9] dg_digit_1b;
dg_digit_1b                 : [0-9] dg_digit_1b | '/' dg_chain_2 | '\\' dg_chain_2 | '-' dg_underscore_chain_2 | '_' dg_underscore_chain_2 | ';' semicolon_dg_1 | $;
dg_chain_2                  : [0-9] dg_digit_2a | 'O-' dg_ether_2 | 'P-' dg_ether_2;
dg_digit_2a                 : [0-9] dg_digit_2a | ':' dg_colon_2;
dg_colon_2                  : [0-9] dg_digit_2b;
dg_digit_2b                 : [0-9] dg_digit_2b | '/' dg_chain_3 | '\\' dg_chain_3 | ';' semicolon_dg_2 | $;
dg_chain_3                  : [0-9] dg_digit_3a | 'O-' dg_ether_3 | 'P-' dg_ether_3;
dg_digit_3a                 : [0-9] dg_digit_3a | ':' dg_colon_3;
dg_colon_3                  : [0-9] dg_digit_3b;
dg_digit_3b                 : [0-9] dg_digit_3b | ';' semicolon_end | $;
dg_underscore_chain_2             : [0-9] dg_underscore_digit_2a | 'O-' dg_underscore_ether_2 | 'P-' dg_underscore_ether_2;
dg_underscore_digit_2a            : [0-9] dg_underscore_digit_2a | ':' dg_underscore_colon_2;
dg_underscore_colon_2             : [0-9] dg_underscore_digit_2b;
dg_underscore_digit_2b            : [0-9] dg_underscore_digit_2b | '-' dg_underscore_chain_3 | '_' dg_underscore_chain_3 | ';' semicolon_underscore_dg_2 | $;
dg_underscore_chain_3             : [0-9] dg_underscore_digit_3a | 'O-' dg_underscore_ether_3 | 'P-' dg_underscore_ether_3;
dg_underscore_digit_3a            : [0-9] dg_underscore_digit_3a | ':' dg_underscore_colon_3;
dg_underscore_colon_3             : [0-9] dg_underscore_digit_3b;
dg_underscore_digit_3b            : [0-9] dg_underscore_digit_3b | ';' semicolon_end | $;

dg_chain_1_bracket                  : [0-9] dg_digit_1a_bracket | 'O-' dg_ether_1_bracket | 'P-' dg_ether_1_bracket;
dg_digit_1a_bracket                 : [0-9] dg_digit_1a_bracket | ':' dg_colon_1_bracket;
dg_colon_1_bracket                  : [0-9] dg_digit_1b_bracket;
dg_digit_1b_bracket                 : [0-9] dg_digit_1b_bracket | '/' dg_chain_2_bracket | '\\' dg_chain_2_bracket | '-' dg_underscore_chain_2_bracket | '_' dg_underscore_chain_2_bracket | ';' semicolon_dg_1_bracket | ')' bracket_end;
dg_chain_2_bracket                  : [0-9] dg_digit_2a_bracket | 'O-' dg_ether_2_bracket | 'P-' dg_ether_2_bracket;
dg_digit_2a_bracket                 : [0-9] dg_digit_2a_bracket | ':' dg_colon_2_bracket;
dg_colon_2_bracket                  : [0-9] dg_digit_2b_bracket;
dg_digit_2b_bracket                 : [0-9] dg_digit_2b_bracket | '/' dg_chain_3_bracket | '\\' dg_chain_3_bracket | ';' semicolon_dg_2_bracket | ')' bracket_end;
dg_chain_3_bracket                  : [0-9] dg_digit_3a_bracket | 'O-' dg_ether_3_bracket | 'P-' dg_ether_3_bracket;
dg_digit_3a_bracket                 : [0-9] dg_digit_3a_bracket | ':' dg_colon_3_bracket;
dg_colon_3_bracket                  : [0-9] dg_digit_3b_bracket;
dg_digit_3b_bracket                 : [0-9] dg_digit_3b_bracket | ';' semicolon_end_bracket | ')' bracket_end;
dg_underscore_chain_2_bracket             : [0-9] dg_underscore_digit_2a_bracket | 'O-' dg_underscore_ether_2_bracket | 'P-' dg_underscore_ether_2_bracket;
dg_underscore_digit_2a_bracket            : [0-9] dg_underscore_digit_2a_bracket | ':' dg_underscore_colon_2_bracket;
dg_underscore_colon_2_bracket             : [0-9] dg_underscore_digit_2b_bracket;
dg_underscore_digit_2b_bracket            : [0-9] dg_underscore_digit_2b_bracket | '-' dg_underscore_chain_3_bracket | '_' dg_underscore_chain_3_bracket | ';' semicolon_underscore_dg_2_bracket | ')' bracket_end;
dg_underscore_chain_3_bracket             : [0-9] dg_underscore_digit_3a_bracket | 'O-' dg_underscore_ether_3_bracket | 'P-' dg_underscore_ether_3_bracket;
dg_underscore_digit_3a_bracket            : [0-9] dg_underscore_digit_3a_bracket | ':' dg_underscore_colon_3_bracket;
dg_underscore_colon_3_bracket             : [0-9] dg_underscore_digit_3b_bracket;
dg_underscore_digit_3b_bracket            : [0-9] dg_underscore_digit_3b_bracket | ';' semicolon_end_bracket | ')' bracket_end;


tg_chain_1                  : [0-9] tg_digit_1a | '(' tg_chain_1_bracket | 'O-' tg_ether_1 | 'P-' tg_ether_1;
tg_digit_1a                 : [0-9] tg_digit_1a | ':' tg_colon_1;
tg_colon_1                  : [0-9] tg_digit_1b;
tg_digit_1b                 : [0-9] tg_digit_1b | '/' tg_chain_2 | '\\' tg_chain_2 | '_' tg_underscore_chain_2 | '-' tg_underscore_chain_2 | ';' semicolon_tg_1 | $;
tg_chain_2                  : [0-9] tg_digit_2a | 'O-' tg_ether_2 | 'P-' tg_ether_2;
tg_digit_2a                 : [0-9] tg_digit_2a | ':' tg_colon_2;
tg_colon_2                  : [0-9] tg_digit_2b;
tg_digit_2b                 : [0-9] tg_digit_2b | '/' tg_chain_3 | '\\' tg_chain_3 | ';' semicolon_tg_2 ;
tg_chain_3                  : [0-9] tg_digit_3a | 'O-' tg_ether_3 | 'P-' tg_ether_3;
tg_digit_3a                 : [0-9] tg_digit_3a | ':' tg_colon_3;
tg_colon_3                  : [0-9] tg_digit_3b;
tg_digit_3b                 : [0-9] tg_digit_3b | ';' semicolon_end | $;
tg_underscore_chain_2             : [0-9] tg_underscore_digit_2a | 'O-' tg_underscore_ether_2 | 'P-' tg_underscore_ether_2;
tg_underscore_digit_2a            : [0-9] tg_underscore_digit_2a | ':' tg_underscore_colon_2;
tg_underscore_colon_2             : [0-9] tg_underscore_digit_2b;
tg_underscore_digit_2b            : [0-9] tg_underscore_digit_2b | '_' tg_underscore_chain_3 | '-' tg_underscore_chain_3 | ';' semicolon_underscore_tg_2 ;
tg_underscore_chain_3             : [0-9] tg_underscore_digit_3a | 'O-' tg_underscore_ether_3 | 'P-' tg_underscore_ether_3;
tg_underscore_digit_3a            : [0-9] tg_underscore_digit_3a | ':' tg_underscore_colon_3;
tg_underscore_colon_3             : [0-9] tg_underscore_digit_3b;
tg_underscore_digit_3b            : [0-9] tg_underscore_digit_3b | ';' semicolon_end | $;

tg_chain_1_bracket                  : [0-9] tg_digit_1a_bracket | 'O-' tg_ether_1_bracket | 'P-' tg_ether_1_bracket;
tg_digit_1a_bracket                 : [0-9] tg_digit_1a_bracket | ':' tg_colon_1_bracket;
tg_colon_1_bracket                  : [0-9] tg_digit_1b_bracket;
tg_digit_1b_bracket                 : [0-9] tg_digit_1b_bracket | '/' tg_chain_2_bracket | '\\' tg_chain_2_bracket | '_' tg_underscore_chain_2_bracket | '-' tg_underscore_chain_2_bracket | ';' semicolon_tg_1_bracket | ')' bracket_end;
tg_chain_2_bracket                  : [0-9] tg_digit_2a_bracket | 'O-' tg_ether_2_bracket | 'P-' tg_ether_2_bracket;
tg_digit_2a_bracket                 : [0-9] tg_digit_2a_bracket | ':' tg_colon_2_bracket;
tg_colon_2_bracket                  : [0-9] tg_digit_2b_bracket;
tg_digit_2b_bracket                 : [0-9] tg_digit_2b_bracket | '/' tg_chain_3_bracket | '\\' tg_chain_3_bracket | ';' semicolon_tg_2_bracket;
tg_chain_3_bracket                  : [0-9] tg_digit_3a_bracket | 'O-' tg_ether_3_bracket | 'P-' tg_ether_3_bracket;
tg_digit_3a_bracket                 : [0-9] tg_digit_3a_bracket | ':' tg_colon_3_bracket;
tg_colon_3_bracket                  : [0-9] tg_digit_3b_bracket;
tg_digit_3b_bracket                 : [0-9] tg_digit_3b_bracket | ';' semicolon_end_bracket | ')' bracket_end;
tg_underscore_chain_2_bracket             : [0-9] tg_underscore_digit_2a_bracket | 'O-' tg_underscore_ether_2_bracket | 'P-' tg_underscore_ether_2_bracket;
tg_underscore_digit_2a_bracket            : [0-9] tg_underscore_digit_2a_bracket | ':' tg_underscore_colon_2_bracket;
tg_underscore_colon_2_bracket             : [0-9] tg_underscore_digit_2b_bracket;
tg_underscore_digit_2b_bracket            : [0-9] tg_underscore_digit_2b_bracket | '_' tg_underscore_chain_3_bracket | '-' tg_underscore_chain_3_bracket | ';' semicolon_underscore_tg_2_bracket ;
tg_underscore_chain_3_bracket             : [0-9] tg_underscore_digit_3a_bracket | 'O-' tg_underscore_ether_3_bracket | 'P-' tg_underscore_ether_3_bracket;
tg_underscore_digit_3a_bracket            : [0-9] tg_underscore_digit_3a_bracket | ':' tg_underscore_colon_3_bracket;
tg_underscore_colon_3_bracket             : [0-9] tg_underscore_digit_3b_bracket;
tg_underscore_digit_3b_bracket            : [0-9] tg_underscore_digit_3b_bracket | ';' semicolon_end_bracket |')' bracket_end;



mg_ether_1                        : [0-9] mg_digit_1a;
mg_ether_2                        : [0-9] mg_digit_2a;
mg_ether_3                        : [0-9] mg_digit_3a;
mg_underscore_ether_2             : [0-9] mg_underscore_digit_2a;
mg_underscore_ether_3             : [0-9] mg_underscore_digit_3a;
mg_ether_1_bracket                : [0-9] mg_digit_1a_bracket;
mg_ether_2_bracket                : [0-9] mg_digit_2a_bracket;
mg_ether_3_bracket                : [0-9] mg_digit_3a_bracket;
mg_underscore_ether_2_bracket     : [0-9] mg_underscore_digit_2a_bracket;
mg_underscore_ether_3_bracket     : [0-9] mg_underscore_digit_3a_bracket;
dg_ether_1                        : [0-9] dg_digit_1a;
dg_ether_2                        : [0-9] dg_digit_2a;
dg_ether_3                        : [0-9] dg_digit_3a;
dg_underscore_ether_2             : [0-9] dg_underscore_digit_2a;
dg_underscore_ether_3             : [0-9] dg_underscore_digit_3a;
dg_ether_1_bracket                : [0-9] dg_digit_1a_bracket;
dg_ether_2_bracket                : [0-9] dg_digit_2a_bracket;
dg_ether_3_bracket                : [0-9] dg_digit_3a_bracket;
dg_underscore_ether_2_bracket     : [0-9] dg_underscore_digit_2a_bracket;
dg_underscore_ether_3_bracket     : [0-9] dg_underscore_digit_3a_bracket;
tg_ether_1                        : [0-9] tg_digit_1a;
tg_ether_2                        : [0-9] tg_digit_2a;
tg_ether_3                        : [0-9] tg_digit_3a;
tg_underscore_ether_2             : [0-9] tg_underscore_digit_2a;
tg_underscore_ether_3             : [0-9] tg_underscore_digit_3a;
tg_ether_1_bracket                : [0-9] tg_digit_1a_bracket;
tg_ether_2_bracket                : [0-9] tg_digit_2a_bracket;
tg_ether_3_bracket                : [0-9] tg_digit_3a_bracket;
tg_underscore_ether_2_bracket     : [0-9] tg_underscore_digit_2a_bracket;
tg_underscore_ether_3_bracket     : [0-9] tg_underscore_digit_3a_bracket;

semicolon_mg_1                   : [0-9] oxygen_count_mg_1;
oxygen_count_mg_1                : [0-9] oxygen_count_mg_1 | '/' mg_chain_2 | '\\' mg_chain_2 | '_' mg_underscore_chain_2 | '-' mg_underscore_chain_2 | $;
semicolon_mg_2                   : [0-9] oxygen_count_mg_2;
oxygen_count_mg_2                : [0-9] oxygen_count_mg_2 | '/' mg_chain_3 | '\\' mg_chain_3;
semicolon_underscore_mg_2        : [0-9] oxygen_count_underscore_mg_2;
oxygen_count_underscore_mg_2     : [0-9] oxygen_count_underscore_mg_2 | '_' mg_underscore_chain_3 | '-' mg_underscore_chain_3 ;
semicolon_mg_1_bracket                   : [0-9] oxygen_count_mg_1_bracket;
oxygen_count_mg_1_bracket                : [0-9] oxygen_count_mg_1_bracket | '/' mg_chain_2_bracket | '\\' mg_chain_2_bracket | '_' mg_underscore_chain_2_bracket | '-' mg_underscore_chain_2_bracket | ')' bracket_end;
semicolon_mg_2_bracket                   : [0-9] oxygen_count_mg_2_bracket;
oxygen_count_mg_2_bracket                : [0-9] oxygen_count_mg_2_bracket | '/' mg_chain_3_bracket | '\\' mg_chain_3_bracket;
semicolon_underscore_mg_2_bracket        : [0-9] oxygen_count_underscore_mg_2_bracket;
oxygen_count_underscore_mg_2_bracket     : [0-9] oxygen_count_underscore_mg_2_bracket | '_' mg_underscore_chain_3_bracket | '-' mg_underscore_chain_3_bracket;

semicolon_dg_1                   : [0-9] oxygen_count_dg_1;
oxygen_count_dg_1                : [0-9] oxygen_count_dg_1 | '/' dg_chain_2 | '\\' dg_chain_2 | '_' dg_underscore_chain_2 | '-' dg_underscore_chain_2 | $;
semicolon_dg_2                   : [0-9] oxygen_count_dg_2;
oxygen_count_dg_2                : [0-9] oxygen_count_dg_2 | '/' dg_chain_3 | '\\' dg_chain_3 | $;
semicolon_underscore_dg_2        : [0-9] oxygen_count_underscore_dg_2;
oxygen_count_underscore_dg_2     : [0-9] oxygen_count_underscore_dg_2 | '_' dg_underscore_chain_3 | '-' dg_underscore_chain_3 | $;
semicolon_dg_1_bracket                   : [0-9] oxygen_count_dg_1_bracket;
oxygen_count_dg_1_bracket                : [0-9] oxygen_count_dg_1_bracket | '/' dg_chain_2_bracket | '\\' dg_chain_2_bracket | '_' dg_underscore_chain_2_bracket | '-' dg_underscore_chain_2_bracket | ')' bracket_end;
semicolon_dg_2_bracket                   : [0-9] oxygen_count_dg_2_bracket;
oxygen_count_dg_2_bracket                : [0-9] oxygen_count_dg_2_bracket | '/' dg_chain_3_bracket | '\\' dg_chain_3_bracket | ')' bracket_end;
semicolon_underscore_dg_2_bracket        : [0-9] oxygen_count_underscore_dg_2_bracket;
oxygen_count_underscore_dg_2_bracket     : [0-9] oxygen_count_underscore_dg_2_bracket | '_' dg_underscore_chain_3_bracket | '-' dg_underscore_chain_3_bracket | ')' bracket_end;

semicolon_tg_1                   : [0-9] oxygen_count_tg_1;
oxygen_count_tg_1                : [0-9] oxygen_count_tg_1 | '/' tg_chain_2 | '\\' tg_chain_2 | '_' tg_underscore_chain_2 | '-' tg_underscore_chain_2 | $;
semicolon_tg_2                   : [0-9] oxygen_count_tg_2;
oxygen_count_tg_2                : [0-9] oxygen_count_tg_2 | '/' tg_chain_3 | '\\' tg_chain_3;
semicolon_underscore_tg_2        : [0-9] oxygen_count_underscore_tg_2;
oxygen_count_underscore_tg_2     : [0-9] oxygen_count_underscore_tg_2 | '_' tg_underscore_chain_3 | '-' tg_underscore_chain_3;
semicolon_tg_1_bracket                   : [0-9] oxygen_count_tg_1_bracket;
oxygen_count_tg_1_bracket                : [0-9] oxygen_count_tg_1_bracket | '/' tg_chain_2_bracket | '\\' tg_chain_2_bracket | '_' tg_underscore_chain_2_bracket | '-' tg_underscore_chain_2_bracket | ')' bracket_end;
semicolon_tg_2_bracket                   : [0-9] oxygen_count_tg_2_bracket;
oxygen_count_tg_2_bracket                : [0-9] oxygen_count_tg_2_bracket | '/' tg_chain_3_bracket | '\\' tg_chain_3_bracket;
semicolon_underscore_tg_2_bracket        : [0-9] oxygen_count_underscore_tg_2_bracket;
oxygen_count_underscore_tg_2_bracket     : [0-9] oxygen_count_underscore_tg_2_bracket | '_' tg_underscore_chain_3_bracket | '-' tg_underscore_chain_3_bracket;

semicolon_end                    : [0-9] oxygen_count_end;
oxygen_count_end                 : [0-9] oxygen_count_end | $;
semicolon_end_bracket            : [0-9] oxygen_count_end_bracket;
oxygen_count_end_bracket         : [0-9] oxygen_count_end_bracket | ')' bracket_end;


bracket_end                 : $;
$                           : EOF;


// Basic Lexer Tokens
WHITESPACE                  : [ \t]+ -> skip ;
NEWLINE                     : [\r\n]+ -> skip ;



