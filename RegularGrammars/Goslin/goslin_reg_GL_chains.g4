grammar goslin_reg_GL_chains;

mg_chain_1                  : [0-9] mg_digit_1a | 'O-' mg_ether_1 | 'P-' mg_ether_1;
mg_digit_1a                 : [0-9] mg_digit_1a | ':' mg_colon_1;
mg_colon_1                  : [0-9] mg_digit_1b;
mg_digit_1b                 : [0-9] mg_digit_1b | ';' semicolon_end | $;


dg_chain_1                  : [0-9] dg_digit_1a | 'O-' dg_ether_1 | 'P-' dg_ether_1;
dg_digit_1a                 : [0-9] dg_digit_1a | ':' dg_colon_1;
dg_colon_1                  : [0-9] dg_digit_1b;
dg_digit_1b                 : [0-9] dg_digit_1b | '/' dg_chain_2 | '\\' dg_chain_2 | '_' dg_underscore_chain_2 | '-' dg_underscore_chain_2 | ';' semicolon_dg1 | $;
dg_chain_2                  : [0-9] dg_digit_2a | 'O-' dg_ether_2 | 'P-' dg_ether_2;
dg_digit_2a                 : [0-9] dg_digit_2a | ':' dg_colon_2;
dg_colon_2                  : [0-9] dg_digit_2b;
dg_digit_2b                 : [0-9] dg_digit_2b | ';' semicolon_end | $;
dg_underscore_chain_2       : [0-9] dg_underscore_digit_2a | 'O-' dg_underscore_ether_2 | 'P-' dg_underscore_ether_2;
dg_underscore_digit_2a      : [0-9] dg_underscore_digit_2a | ':' dg_underscore_colon_2;
dg_underscore_colon_2       : [0-9] dg_underscore_digit_2b;
dg_underscore_digit_2b      : [0-9] dg_underscore_digit_2b | ';' semicolon_end | $;

tg_chain_1                  : [0-9] tg_digit_1a | 'O-' tg_ether_1 | 'P-' tg_ether_1;
tg_digit_1a                 : [0-9] tg_digit_1a | ':' tg_colon_1;
tg_colon_1                  : [0-9] tg_digit_1b;
tg_digit_1b                 : [0-9] tg_digit_1b | '/' tg_chain_2 | '\\' tg_chain_2 | '_' tg_underscore_chain_2 | '-' tg_underscore_chain_2 | ';' semicolon_tg1 | $;
tg_chain_2                  : [0-9] tg_digit_2a | 'O-' tg_ether_2 | 'P-' tg_ether_2;
tg_digit_2a                 : [0-9] tg_digit_2a | ':' tg_colon_2;
tg_colon_2                  : [0-9] tg_digit_2b;
tg_digit_2b                 : [0-9] tg_digit_2b | '/' tg_chain_3 | '\\' tg_chain_3 | ';' semicolon_tg2_sorted;
tg_chain_3                  : [0-9] tg_digit_3a | 'O-' tg_ether_3 | 'P-' tg_ether_3;
tg_digit_3a                 : [0-9] tg_digit_3a | ':' tg_colon_3;
tg_colon_3                  : [0-9] tg_digit_3b;
tg_digit_3b                 : [0-9] tg_digit_3b | ';' semicolon_end | $;
tg_underscore_chain_2       : [0-9] tg_underscore_digit_2a | 'O-' tg_underscore_ether_2 | 'P-' tg_underscore_ether_2;
tg_underscore_digit_2a      : [0-9] tg_underscore_digit_2a | ':' tg_underscore_colon_2;
tg_underscore_colon_2       : [0-9] tg_underscore_digit_2b;
tg_underscore_digit_2b      : [0-9] tg_underscore_digit_2b | '_' tg_underscore_chain_3 | '-' tg_underscore_chain_3 | ';' semicolon_tg2_unsorted;
tg_underscore_chain_3       : [0-9] tg_underscore_digit_3a | 'O-' tg_underscore_ether_3 | 'P-' tg_underscore_ether_3;
tg_underscore_digit_3a      : [0-9] tg_underscore_digit_3a | ':' tg_underscore_colon_3;
tg_underscore_colon_3       : [0-9] tg_underscore_digit_3b;
tg_underscore_digit_3b      : [0-9] tg_underscore_digit_3b  | ';' semicolon_end | $;



mg_ether_1                        : [0-9] mg_digit_1a;
dg_ether_1                        : [0-9] dg_digit_1a;
dg_ether_2                        : [0-9] dg_digit_2a;
dg_underscore_ether_2             : [0-9] dg_underscore_digit_2a;
tg_ether_1                        : [0-9] tg_digit_1a;
tg_ether_2                        : [0-9] tg_digit_2a;
tg_ether_3                        : [0-9] tg_digit_3a;
tg_underscore_ether_2             : [0-9] tg_underscore_digit_2a;
tg_underscore_ether_3             : [0-9] tg_underscore_digit_3a;

semicolon_end                : [0-9] oxygen_count_end;
oxygen_count_end             : [0-9] oxygen_count_end | $;

semicolon_dg1                : [0-9] oxygen_count_dg1;
oxygen_count_dg1             : [0-9] oxygen_count_dg1 | '/' dg_chain_2 | '\\' dg_chain_2 | '_' dg_underscore_chain_2 | '-' dg_underscore_chain_2 | $;

semicolon_tg1                : [0-9] oxygen_count_tg1;
oxygen_count_tg1             : [0-9] oxygen_count_tg1 | '/' tg_chain_2 | '\\' tg_chain_2 | '_' tg_underscore_chain_2 | '-' tg_underscore_chain_2 | $;

semicolon_tg2_sorted         : [0-9] oxygen_count_tg2_sorted;
oxygen_count_tg2_sorted      : [0-9] oxygen_count_tg2_sorted | '/' tg_chain_3 | '\\' tg_chain_3;

semicolon_tg2_unsorted       : [0-9] oxygen_count_tg2_unsorted;
oxygen_count_tg2_unsorted    : [0-9] oxygen_count_tg2_unsorted | '_' tg_underscore_chain_3 | '-' tg_underscore_chain_3;
$                            : EOF;


// Basic Lexer Tokens
WHITESPACE                   : [ \t]+ -> skip ;
NEWLINE                      : [\r\n]+ -> skip ;
