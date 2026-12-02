grammar shorthand_reg_GP_chains;

/*
1 chain:

2 chains:

4 chains: CL, LCL (3 filled + 1 empty), BMP (2 filled + 2 empty)


1-chain (lyso): 2 positions exist on the glycerol, only 1 is filled. At molecular species level the empty position is simply not written (LPC 16:0). At sn-position level the empty position is explicitly shown as 0:0 (LPC 16:0/0:0).
2-chain: both positions filled.
4-chain (CL): CL has two glycerol backbones briled by phosphate, giving 4 positions, all filled. LCL (lyso-CL) has 3 filled + one 0:0.
BMP correction: BMP is a special case. It also has 4 positions (sn-2/sn-3/sn-2′/sn-3′), but only 2 are filled, the sn-3 and sn-3′ positions are always 0:0. So at sn-position level: BMP 16:0/0:0/18:1/0:0. It's not a lyso form, it's structurally defined that way.
*/

l_chain_1                  : [0-9] l_digit_1a | 'O-' l_ether_1 | 'P-' l_ether_1;
l_digit_1a                 : [0-9] l_digit_1a | ':' l_colon_1;
l_colon_1                  : [0-9] l_digit_1b;
l_digit_1b                 : [0-9] l_digit_1b | '/' l_chain_2 | ';' l_semicolon_1b | $;
l_chain_2                  : [0-9] l_digit_2a | 'O-' l_ether_2 | 'P-' l_ether_2;
l_digit_2a                 : [0-9] l_digit_2a | ':' l_colon_2;
l_colon_2                  : [0-9] l_digit_2b;
l_digit_2b                 : [0-9] l_digit_2b | ';' l_semicolon_2b | $;

p_chain_1                  : [0-9] p_digit_1a | 'O-' p_ether_1 | 'P-' p_ether_1;
p_digit_1a                 : [0-9] p_digit_1a | ':' p_colon_1;
p_colon_1                  : [0-9] p_digit_1b;
p_digit_1b                 : [0-9] p_digit_1b | '/' p_chain_2 | '_' p_underscore_chain_2 | ';' p_semicolon_1b | $;
p_chain_2                  : [0-9] p_digit_2a | 'O-' p_ether_2 | 'P-' p_ether_2;
p_digit_2a                 : [0-9] p_digit_2a | ':' p_colon_2;
p_colon_2                  : [0-9] p_digit_2b;
p_digit_2b                 : [0-9] p_digit_2b | ';' p_semicolon_2b | $;
p_underscore_chain_2             : [0-9] p_underscore_digit_2a | 'O-' p_underscore_ether_2 | 'P-' p_underscore_ether_2;
p_underscore_digit_2a            : [0-9] p_underscore_digit_2a | ':' p_underscore_colon_2;
p_underscore_colon_2             : [0-9] p_underscore_digit_2b;
p_underscore_digit_2b            : [0-9] p_underscore_digit_2b | ';' p_underscore_semicolon_2b | $;

bmp_chain_1                  : [0-9] bmp_digit_1a | 'O-' bmp_ether_1 | 'P-' bmp_ether_1;
bmp_digit_1a                 : [0-9] bmp_digit_1a | ':' bmp_colon_1;
bmp_colon_1                  : [0-9] bmp_digit_1b;
bmp_digit_1b                 : [0-9] bmp_digit_1b | '/' bmp_chain_2 | '_' bmp_underscore_chain_2 | ';' bmp_semicolon_1b | $;
bmp_chain_2                  : [0-9] bmp_digit_2a | 'O-' bmp_ether_2 | 'P-' bmp_ether_2;
bmp_digit_2a                 : [0-9] bmp_digit_2a | ':' bmp_colon_2;
bmp_colon_2                  : [0-9] bmp_digit_2b;
bmp_digit_2b                 : [0-9] bmp_digit_2b | '/' bmp_chain_3 | ';' bmp_semicolon_2b;
bmp_underscore_chain_2             : [0-9] bmp_underscore_digit_2a | 'O-' bmp_underscore_ether_2 | 'P-' bmp_underscore_ether_2;
bmp_underscore_digit_2a            : [0-9] bmp_underscore_digit_2a | ':' bmp_underscore_colon_2;
bmp_underscore_colon_2             : [0-9] bmp_underscore_digit_2b;
bmp_underscore_digit_2b            : [0-9] bmp_underscore_digit_2b | ';' bmp_underscore_semicolon_2b | $;
bmp_chain_3                  : [0-9] bmp_digit_3a | 'O-' bmp_ether_3 | 'P-' bmp_ether_3;
bmp_digit_3a                 : [0-9] bmp_digit_3a | ':' bmp_colon_3;
bmp_colon_3                  : [0-9] bmp_digit_3b;
bmp_digit_3b                 : [0-9] bmp_digit_3b | '/' bmp_chain_4 | ';' bmp_semicolon_3b;
bmp_chain_4                  : [0-9] bmp_digit_4a | 'O-' bmp_ether_4 | 'P-' bmp_ether_4;
bmp_digit_4a                 : [0-9] bmp_digit_4a | ':' bmp_colon_4;
bmp_colon_4                  : [0-9] bmp_digit_4b;
bmp_digit_4b                 : [0-9] bmp_digit_4b | ';' bmp_semicolon_4b | $;

cl_chain_1                  : [0-9] cl_digit_1a | 'O-' cl_ether_1 | 'P-' cl_ether_1;
cl_digit_1a                 : [0-9] cl_digit_1a | ':' cl_colon_1;
cl_colon_1                  : [0-9] cl_digit_1b;
cl_digit_1b                 : [0-9] cl_digit_1b | '/' cl_chain_2 | '_' cl_underscore_chain_2 | ';' cl_semicolon_1b | $;
cl_chain_2                  : [0-9] cl_digit_2a | 'O-' cl_ether_2 | 'P-' cl_ether_2;
cl_digit_2a                 : [0-9] cl_digit_2a | ':' cl_colon_2;
cl_colon_2                  : [0-9] cl_digit_2b;
cl_digit_2b                 : [0-9] cl_digit_2b | '/' cl_chain_3 | ';' cl_semicolon_2b;
cl_chain_3                  : [0-9] cl_digit_3a | 'O-' cl_ether_3 | 'P-' cl_ether_3;
cl_digit_3a                 : [0-9] cl_digit_3a | ':' cl_colon_3;
cl_colon_3                  : [0-9] cl_digit_3b;
cl_digit_3b                 : [0-9] cl_digit_3b | '/' cl_chain_4 | ';' cl_semicolon_3b;
cl_chain_4                  : [0-9] cl_digit_4a | 'O-' cl_ether_4 | 'P-' cl_ether_4;
cl_digit_4a                 : [0-9] cl_digit_4a | ':' cl_colon_4;
cl_colon_4                  : [0-9] cl_digit_4b;
cl_digit_4b                 : [0-9] cl_digit_4b | ';' cl_semicolon_4b | $;
cl_underscore_chain_2             : [0-9] cl_underscore_digit_2a | 'O-' cl_underscore_ether_2 | 'P-' cl_underscore_ether_2;
cl_underscore_digit_2a            : [0-9] cl_underscore_digit_2a | ':' cl_underscore_colon_2;
cl_underscore_colon_2             : [0-9] cl_underscore_digit_2b;
cl_underscore_digit_2b            : [0-9] cl_underscore_digit_2b | '_' cl_underscore_chain_3 | ';' cl_underscore_semicolon_2b;
cl_underscore_chain_3             : [0-9] cl_underscore_digit_3a | 'O-' cl_underscore_ether_3 | 'P-' cl_underscore_ether_3;
cl_underscore_digit_3a            : [0-9] cl_underscore_digit_3a | ':' cl_underscore_colon_3;
cl_underscore_colon_3             : [0-9] cl_underscore_digit_3b;
cl_underscore_digit_3b            : [0-9] cl_underscore_digit_3b | '_' cl_underscore_chain_4 | ';' cl_underscore_semicolon_3b;
cl_underscore_chain_4             : [0-9] cl_underscore_digit_4a | 'O-' cl_underscore_ether_4 | 'P-' cl_underscore_ether_4;
cl_underscore_digit_4a            : [0-9] cl_underscore_digit_4a | ':' cl_underscore_colon_4;
cl_underscore_colon_4             : [0-9] cl_underscore_digit_4b;
cl_underscore_digit_4b            : [0-9] cl_underscore_digit_4b | ';' cl_underscore_semicolon_4b | $;

lcl_chain_1                  : [0-9] lcl_digit_1a | 'O-' lcl_ether_1 | 'P-' lcl_ether_1;
lcl_digit_1a                 : [0-9] lcl_digit_1a | ':' lcl_colon_1;
lcl_colon_1                  : [0-9] lcl_digit_1b;
lcl_digit_1b                 : [0-9] lcl_digit_1b | '/' lcl_chain_2 | '_' lcl_underscore_chain_2 | ';' lcl_semicolon_1b | $;
lcl_chain_2                  : [0-9] lcl_digit_2a | 'O-' lcl_ether_2 | 'P-' lcl_ether_2;
lcl_digit_2a                 : [0-9] lcl_digit_2a | ':' lcl_colon_2;
lcl_colon_2                  : [0-9] lcl_digit_2b;
lcl_digit_2b                 : [0-9] lcl_digit_2b | '/' lcl_chain_3 | ';' lcl_semicolon_2b;
lcl_chain_3                  : [0-9] lcl_digit_3a | 'O-' lcl_ether_3 | 'P-' lcl_ether_3;
lcl_digit_3a                 : [0-9] lcl_digit_3a | ':' lcl_colon_3;
lcl_colon_3                  : [0-9] lcl_digit_3b;
lcl_digit_3b                 : [0-9] lcl_digit_3b | '/' lcl_chain_4 | ';' lcl_semicolon_3b;
lcl_chain_4                  : [0-9] lcl_digit_4a | 'O-' lcl_ether_4 | 'P-' lcl_ether_4;
lcl_digit_4a                 : [0-9] lcl_digit_4a | ':' lcl_colon_4;
lcl_colon_4                  : [0-9] lcl_digit_4b;
lcl_digit_4b                 : [0-9] lcl_digit_4b | ';' lcl_semicolon_4b | $;
lcl_underscore_chain_2             : [0-9] lcl_underscore_digit_2a | 'O-' lcl_underscore_ether_2 | 'P-' lcl_underscore_ether_2;
lcl_underscore_digit_2a            : [0-9] lcl_underscore_digit_2a | ':' lcl_underscore_colon_2;
lcl_underscore_colon_2             : [0-9] lcl_underscore_digit_2b;
lcl_underscore_digit_2b            : [0-9] lcl_underscore_digit_2b | '_' lcl_underscore_chain_3 | ';' lcl_underscore_semicolon_2b;
lcl_underscore_chain_3             : [0-9] lcl_underscore_digit_3a | 'O-' lcl_underscore_ether_3 | 'P-' lcl_underscore_ether_3;
lcl_underscore_digit_3a            : [0-9] lcl_underscore_digit_3a | ':' lcl_underscore_colon_3;
lcl_underscore_colon_3             : [0-9] lcl_underscore_digit_3b;
lcl_underscore_digit_3b            : [0-9] lcl_underscore_digit_3b | ';' lcl_underscore_semicolon_3b | $;



l_ether_1                         : [0-9] l_digit_1a;
l_ether_2                         : [0-9] l_digit_2a;
p_ether_1                         : [0-9] p_digit_1a;
p_ether_2                         : [0-9] p_digit_2a;
p_underscore_ether_2              : [0-9] p_underscore_digit_2a;
bmp_ether_1                       : [0-9] bmp_digit_1a;
bmp_ether_2                       : [0-9] bmp_digit_2a;
bmp_underscore_ether_2            : [0-9] bmp_underscore_digit_2a;
bmp_ether_3                       : [0-9] bmp_digit_3a;
bmp_ether_4                       : [0-9] bmp_digit_4a;
cl_ether_1                        : [0-9] cl_digit_1a;
cl_ether_2                        : [0-9] cl_digit_2a;
cl_ether_3                        : [0-9] cl_digit_3a;
cl_ether_4                        : [0-9] cl_digit_4a;
cl_underscore_ether_2             : [0-9] cl_underscore_digit_2a;
cl_underscore_ether_3             : [0-9] cl_underscore_digit_3a;
cl_underscore_ether_4             : [0-9] cl_underscore_digit_4a;
lcl_ether_1                       : [0-9] lcl_digit_1a;
lcl_ether_2                       : [0-9] lcl_digit_2a;
lcl_ether_3                       : [0-9] lcl_digit_3a;
lcl_ether_4                       : [0-9] lcl_digit_4a;
lcl_underscore_ether_2            : [0-9] lcl_underscore_digit_2a;
lcl_underscore_ether_3            : [0-9] lcl_underscore_digit_3a;


// One ';O...' trailer per chain, so a chain carrying an oxygen count can
// still be followed by the next chain. Sharing a single trailer could not:
// it had no way to know which chain to return to. Same shape as shorthand_reg_SP_chains.g4.
l_semicolon_1b                    : 'O' l_oxygen_1b;
l_oxygen_1b                       : [0-9] l_oxygen_count_1b | '/' l_chain_2 | $;
l_oxygen_count_1b                 : [0-9] l_oxygen_count_1b | '/' l_chain_2 | $;
l_semicolon_2b                    : 'O' l_oxygen_2b;
l_oxygen_2b                       : [0-9] l_oxygen_count_2b | $;
l_oxygen_count_2b                 : [0-9] l_oxygen_count_2b | $;
p_semicolon_1b                    : 'O' p_oxygen_1b;
p_oxygen_1b                       : [0-9] p_oxygen_count_1b | '/' p_chain_2 | '_' p_underscore_chain_2 | $;
p_oxygen_count_1b                 : [0-9] p_oxygen_count_1b | '/' p_chain_2 | '_' p_underscore_chain_2 | $;
p_semicolon_2b                    : 'O' p_oxygen_2b;
p_oxygen_2b                       : [0-9] p_oxygen_count_2b | $;
p_oxygen_count_2b                 : [0-9] p_oxygen_count_2b | $;
p_underscore_semicolon_2b         : 'O' p_underscore_oxygen_2b;
p_underscore_oxygen_2b            : [0-9] p_underscore_oxygen_count_2b | $;
p_underscore_oxygen_count_2b      : [0-9] p_underscore_oxygen_count_2b | $;
bmp_semicolon_1b                  : 'O' bmp_oxygen_1b;
bmp_oxygen_1b                     : [0-9] bmp_oxygen_count_1b | '/' bmp_chain_2 | '_' bmp_underscore_chain_2 | $;
bmp_oxygen_count_1b               : [0-9] bmp_oxygen_count_1b | '/' bmp_chain_2 | '_' bmp_underscore_chain_2 | $;
bmp_underscore_semicolon_2b       : 'O' bmp_underscore_oxygen_2b;
bmp_underscore_oxygen_2b          : [0-9] bmp_underscore_oxygen_count_2b | $;
bmp_underscore_oxygen_count_2b    : [0-9] bmp_underscore_oxygen_count_2b | $;
bmp_semicolon_4b                  : 'O' bmp_oxygen_4b;
bmp_oxygen_4b                     : [0-9] bmp_oxygen_count_4b | $;
bmp_oxygen_count_4b               : [0-9] bmp_oxygen_count_4b | $;
cl_semicolon_1b                   : 'O' cl_oxygen_1b;
cl_oxygen_1b                      : [0-9] cl_oxygen_count_1b | '/' cl_chain_2 | '_' cl_underscore_chain_2 | $;
cl_oxygen_count_1b                : [0-9] cl_oxygen_count_1b | '/' cl_chain_2 | '_' cl_underscore_chain_2 | $;
cl_semicolon_4b                   : 'O' cl_oxygen_4b;
cl_oxygen_4b                      : [0-9] cl_oxygen_count_4b | $;
cl_oxygen_count_4b                : [0-9] cl_oxygen_count_4b | $;
cl_underscore_semicolon_4b        : 'O' cl_underscore_oxygen_4b;
cl_underscore_oxygen_4b           : [0-9] cl_underscore_oxygen_count_4b | $;
cl_underscore_oxygen_count_4b     : [0-9] cl_underscore_oxygen_count_4b | $;
lcl_semicolon_1b                  : 'O' lcl_oxygen_1b;
lcl_oxygen_1b                     : [0-9] lcl_oxygen_count_1b | '/' lcl_chain_2 | '_' lcl_underscore_chain_2 | $;
lcl_oxygen_count_1b               : [0-9] lcl_oxygen_count_1b | '/' lcl_chain_2 | '_' lcl_underscore_chain_2 | $;
lcl_semicolon_4b                  : 'O' lcl_oxygen_4b;
lcl_oxygen_4b                     : [0-9] lcl_oxygen_count_4b | $;
lcl_oxygen_count_4b               : [0-9] lcl_oxygen_count_4b | $;
lcl_underscore_semicolon_3b       : 'O' lcl_underscore_oxygen_3b;
lcl_underscore_oxygen_3b          : [0-9] lcl_underscore_oxygen_count_3b | $;
lcl_underscore_oxygen_count_3b    : [0-9] lcl_underscore_oxygen_count_3b | $;


bmp_semicolon_2b                  : 'O' bmp_oxygen_2b;
bmp_oxygen_2b                     : [0-9] bmp_oxygen_count_2b | '/' bmp_chain_3;
bmp_oxygen_count_2b               : [0-9] bmp_oxygen_count_2b | '/' bmp_chain_3;
bmp_semicolon_3b                  : 'O' bmp_oxygen_3b;
bmp_oxygen_3b                     : [0-9] bmp_oxygen_count_3b | '/' bmp_chain_4;
bmp_oxygen_count_3b               : [0-9] bmp_oxygen_count_3b | '/' bmp_chain_4;
cl_semicolon_2b                   : 'O' cl_oxygen_2b;
cl_oxygen_2b                      : [0-9] cl_oxygen_count_2b | '/' cl_chain_3;
cl_oxygen_count_2b                : [0-9] cl_oxygen_count_2b | '/' cl_chain_3;
cl_semicolon_3b                   : 'O' cl_oxygen_3b;
cl_oxygen_3b                      : [0-9] cl_oxygen_count_3b | '/' cl_chain_4;
cl_oxygen_count_3b                : [0-9] cl_oxygen_count_3b | '/' cl_chain_4;
cl_underscore_semicolon_2b        : 'O' cl_underscore_oxygen_2b;
cl_underscore_oxygen_2b           : [0-9] cl_underscore_oxygen_count_2b | '_' cl_underscore_chain_3;
cl_underscore_oxygen_count_2b     : [0-9] cl_underscore_oxygen_count_2b | '_' cl_underscore_chain_3;
cl_underscore_semicolon_3b        : 'O' cl_underscore_oxygen_3b;
cl_underscore_oxygen_3b           : [0-9] cl_underscore_oxygen_count_3b | '_' cl_underscore_chain_4;
cl_underscore_oxygen_count_3b     : [0-9] cl_underscore_oxygen_count_3b | '_' cl_underscore_chain_4;
lcl_semicolon_2b                  : 'O' lcl_oxygen_2b;
lcl_oxygen_2b                     : [0-9] lcl_oxygen_count_2b | '/' lcl_chain_3;
lcl_oxygen_count_2b               : [0-9] lcl_oxygen_count_2b | '/' lcl_chain_3;
lcl_semicolon_3b                  : 'O' lcl_oxygen_3b;
lcl_oxygen_3b                     : [0-9] lcl_oxygen_count_3b | '/' lcl_chain_4;
lcl_oxygen_count_3b               : [0-9] lcl_oxygen_count_3b | '/' lcl_chain_4;
lcl_underscore_semicolon_2b       : 'O' lcl_underscore_oxygen_2b;
lcl_underscore_oxygen_2b          : [0-9] lcl_underscore_oxygen_count_2b | '_' lcl_underscore_chain_3;
lcl_underscore_oxygen_count_2b    : [0-9] lcl_underscore_oxygen_count_2b | '_' lcl_underscore_chain_3;

$                           : EOF;


// Basic Lexer Tokens
WHITESPACE                  : [ \t]+ -> skip ;
NEWLINE                     : [\r\n]+ -> skip ;
