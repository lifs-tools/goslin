grammar LipidMaps_reg_GP_chains;

/*
1 chain:

2 chains:

4 chains: CL, LCL (3 filled + 1 empty), BMP (2 filled + 2 empty)


1-chain (lyso): 2 positions exist on the glycerol, only 1 is filled. At molecular species level the empty position is simply not written (LPC 16:0). At sn-position level the empty position is explicitly shown as 0:0 (LPC 16:0/0:0).
2-chain: both positions filled.
4-chain (CL): CL has two glycerol backbones briled by phosphate, giving 4 positions, all filled. LCL (lyso-CL) has 3 filled + one 0:0.
BMP correction: BMP is a special case. It also has 4 positions (sn-2/sn-3/sn-2′/sn-3′), but only 2 are filled, the sn-3 and sn-3′ positions are always 0:0. So at sn-position level: BMP 16:0/0:0/18:1/0:0. It's not a lyso form, it's structurally defined that way.
*/
cpa_chain_1                         : '(' cpa_chain_1_bracket;
cpa_chain_1_bracket                 : [0-9] cpa_digit_1a_bracket | 'O-' cpa_ether_1_bracket | 'P-' cpa_ether_1_bracket;
cpa_digit_1a_bracket                : [0-9] cpa_digit_1a_bracket | ':' cpa_colon_1_bracket;
cpa_colon_1_bracket                 : [0-9] cpa_digit_1b_bracket;
cpa_digit_1b_bracket                : [0-9] cpa_digit_1b_bracket | ';' semicolon_end_bracket | ')' bracket_end;


l_chain_1                  : [0-9] l_digit_1a | '(' l_chain_1_bracket | 'O-' l_ether_1 | 'P-' l_ether_1;
l_digit_1a                 : [0-9] l_digit_1a | ':' l_colon_1;
l_colon_1                  : [0-9] l_digit_1b;
l_digit_1b                 : [0-9] l_digit_1b | '/' l_chain_2 | '\\' l_chain_2 | '_' l_chain_2 | '-' l_chain_2 | ';' semicolon_l | $;
l_chain_2                  : [0-9] l_digit_2a | 'O-' l_ether_2 | 'P-' l_ether_2;
l_digit_2a                 : [0-9] l_digit_2a | ':' l_colon_2;
l_colon_2                  : [0-9] l_digit_2b;
l_digit_2b                 : [0-9] l_digit_2b | ';' semicolon_end | $;

l_chain_1_bracket                  : [0-9] l_digit_1a_bracket | 'O-' l_ether_1_bracket | 'P-' l_ether_1_bracket;
l_digit_1a_bracket                 : [0-9] l_digit_1a_bracket | ':' l_colon_1_bracket;
l_colon_1_bracket                  : [0-9] l_digit_1b_bracket;
l_digit_1b_bracket                 : [0-9] l_digit_1b_bracket | '/' l_chain_2_bracket | '\\' l_chain_2_bracket | '_' l_chain_2_bracket | '-' l_chain_2_bracket | ';' semicolon_l_bracket | ')' bracket_end;
l_chain_2_bracket                  : [0-9] l_digit_2a_bracket | 'O-' l_ether_2_bracket | 'P-' l_ether_2_bracket;
l_digit_2a_bracket                 : [0-9] l_digit_2a_bracket | ':' l_colon_2_bracket;
l_colon_2_bracket                  : [0-9] l_digit_2b_bracket;
l_digit_2b_bracket                 : [0-9] l_digit_2b_bracket | ';' semicolon_end_bracket | ')' bracket_end;


p_chain_1                  : [0-9] p_digit_1a | '(' p_chain_1_bracket | 'O-' p_ether_1 | 'P-' p_ether_1;
p_digit_1a                 : [0-9] p_digit_1a | ':' p_colon_1;
p_colon_1                  : [0-9] p_digit_1b;
p_digit_1b                 : [0-9] p_digit_1b | '/' p_chain_2 | '\\' p_chain_2 | '_' p_chain_2 | '-' p_chain_2 | ';' semicolon_p | $;
p_chain_2                  : [0-9] p_digit_2a | 'O-' p_ether_2 | 'P-' p_ether_2;
p_digit_2a                 : [0-9] p_digit_2a | ':' p_colon_2;
p_colon_2                  : [0-9] p_digit_2b;
p_digit_2b                 : [0-9] p_digit_2b | ';' semicolon_end | $;

p_chain_1_bracket                  : [0-9] p_digit_1a_bracket | 'O-' p_ether_1_bracket | 'P-' p_ether_1_bracket;
p_digit_1a_bracket                 : [0-9] p_digit_1a_bracket | ':' p_colon_1_bracket;
p_colon_1_bracket                  : [0-9] p_digit_1b_bracket;
p_digit_1b_bracket                 : [0-9] p_digit_1b_bracket | '/' p_chain_2_bracket | '\\' p_chain_2_bracket | '_' p_chain_2_bracket | '-' p_chain_2_bracket | ';' semicolon_p_bracket | ')' bracket_end;
p_chain_2_bracket                  : [0-9] p_digit_2a_bracket | 'O-' p_ether_2_bracket | 'P-' p_ether_2_bracket;
p_digit_2a_bracket                 : [0-9] p_digit_2a_bracket | ':' p_colon_2_bracket;
p_colon_2_bracket                  : [0-9] p_digit_2b_bracket;
p_digit_2b_bracket                 : [0-9] p_digit_2b_bracket | ';' semicolon_end_bracket | ')' bracket_end;


threepl_chain_1                  : [0-9] threepl_digit_1a | '(' threepl_chain_1_bracket | 'O-' threepl_ether_1 | 'P-' threepl_ether_1;
threepl_digit_1a                 : [0-9] threepl_digit_1a | ':' threepl_colon_1;
threepl_colon_1                  : [0-9] threepl_digit_1b;
threepl_digit_1b                 : [0-9] threepl_digit_1b | '/' threepl_chain_2 | '\\' threepl_chain_2 | '_' threepl_underscore_chain_2 | '-' threepl_underscore_chain_2 | ';' semicolon_threepl_1 | $;
threepl_chain_2                  : [0-9] threepl_digit_2a | 'O-' threepl_ether_2 | 'P-' threepl_ether_2;
threepl_digit_2a                 : [0-9] threepl_digit_2a | ':' threepl_colon_2;
threepl_colon_2                  : [0-9] threepl_digit_2b;
threepl_digit_2b                 : [0-9] threepl_digit_2b | '/' threepl_chain_3 | '\\' threepl_chain_3 | ';' semicolon_threepl_2 ;
threepl_chain_3                  : [0-9] threepl_digit_3a | 'O-' threepl_ether_3 | 'P-' threepl_ether_3;
threepl_digit_3a                 : [0-9] threepl_digit_3a | ':' threepl_colon_3;
threepl_colon_3                  : [0-9] threepl_digit_3b;
threepl_digit_3b                 : [0-9] threepl_digit_3b | ';' semicolon_end | $ ;
threepl_underscore_chain_2             : [0-9] threepl_underscore_digit_2a | 'O-' threepl_underscore_ether_2 | 'P-' threepl_underscore_ether_2;
threepl_underscore_digit_2a            : [0-9] threepl_underscore_digit_2a | ':' threepl_underscore_colon_2;
threepl_underscore_colon_2             : [0-9] threepl_underscore_digit_2b;
threepl_underscore_digit_2b            : [0-9] threepl_underscore_digit_2b | '_' threepl_underscore_chain_3 | '-' threepl_underscore_chain_3 | ';' semicolon_underscore_threepl_2;
threepl_underscore_chain_3             : [0-9] threepl_underscore_digit_3a | 'O-' threepl_underscore_ether_3 | 'P-' threepl_underscore_ether_3;
threepl_underscore_digit_3a            : [0-9] threepl_underscore_digit_3a | ':' threepl_underscore_colon_3;
threepl_underscore_colon_3             : [0-9] threepl_underscore_digit_3b;
threepl_underscore_digit_3b            : [0-9] threepl_underscore_digit_3b | ';' semicolon_end | $;

threepl_chain_1_bracket                  : [0-9] threepl_digit_1a_bracket | 'O-' threepl_ether_1_bracket | 'P-' threepl_ether_1_bracket;
threepl_digit_1a_bracket                 : [0-9] threepl_digit_1a_bracket | ':' threepl_colon_1_bracket;
threepl_colon_1_bracket                  : [0-9] threepl_digit_1b_bracket;
threepl_digit_1b_bracket                 : [0-9] threepl_digit_1b_bracket | '/' threepl_chain_2_bracket | '\\' threepl_chain_2_bracket | '_' threepl_underscore_chain_2_bracket | '-' threepl_underscore_chain_2_bracket | ';' semicolon_threepl_1_bracket | ')' bracket_end;
threepl_chain_2_bracket                  : [0-9] threepl_digit_2a_bracket | 'O-' threepl_ether_2_bracket | 'P-' threepl_ether_2_bracket;
threepl_digit_2a_bracket                 : [0-9] threepl_digit_2a_bracket | ':' threepl_colon_2_bracket;
threepl_colon_2_bracket                  : [0-9] threepl_digit_2b_bracket;
threepl_digit_2b_bracket                 : [0-9] threepl_digit_2b_bracket | '/' threepl_chain_3_bracket | '\\' threepl_chain_3_bracket | ';' semicolon_threepl_2_bracket ;
threepl_chain_3_bracket                  : [0-9] threepl_digit_3a_bracket | 'O-' threepl_ether_3_bracket | 'P-' threepl_ether_3_bracket;
threepl_digit_3a_bracket                 : [0-9] threepl_digit_3a_bracket | ':' threepl_colon_3_bracket;
threepl_colon_3_bracket                  : [0-9] threepl_digit_3b_bracket;
threepl_digit_3b_bracket                 : [0-9] threepl_digit_3b_bracket | ';' semicolon_end_bracket | ')' bracket_end;
threepl_underscore_chain_2_bracket             : [0-9] threepl_underscore_digit_2a_bracket | 'O-' threepl_underscore_ether_2_bracket | 'P-' threepl_underscore_ether_2_bracket;
threepl_underscore_digit_2a_bracket            : [0-9] threepl_underscore_digit_2a_bracket | ':' threepl_underscore_colon_2_bracket;
threepl_underscore_colon_2_bracket             : [0-9] threepl_underscore_digit_2b_bracket;
threepl_underscore_digit_2b_bracket            : [0-9] threepl_underscore_digit_2b_bracket | '_' threepl_underscore_chain_3_bracket | '-' threepl_underscore_chain_3_bracket | ';' semicolon_underscore_threepl_2_bracket;
threepl_underscore_chain_3_bracket             : [0-9] threepl_underscore_digit_3a_bracket | 'O-' threepl_underscore_ether_3_bracket | 'P-' threepl_underscore_ether_3_bracket;
threepl_underscore_digit_3a_bracket            : [0-9] threepl_underscore_digit_3a_bracket | ':' threepl_underscore_colon_3_bracket;
threepl_underscore_colon_3_bracket             : [0-9] threepl_underscore_digit_3b_bracket;
threepl_underscore_digit_3b_bracket            : [0-9] threepl_underscore_digit_3b_bracket | ';' semicolon_end_bracket | ')' bracket_end;


fourpl_chain_1                  : [0-9] fourpl_digit_1a | '(' fourpl_chain_1_bracket | 'O-' fourpl_ether_1 | 'P-' fourpl_ether_1;
fourpl_digit_1a                 : [0-9] fourpl_digit_1a | ':' fourpl_colon_1;
fourpl_colon_1                  : [0-9] fourpl_digit_1b;
fourpl_digit_1b                 : [0-9] fourpl_digit_1b | '/' fourpl_chain_2 | '\\' fourpl_chain_2 | '_' fourpl_underscore_chain_2 | '-' fourpl_underscore_chain_2 | ';' semicolon_fourpl_1 | $;
fourpl_chain_2                  : [0-9] fourpl_digit_2a | 'O-' fourpl_ether_2 | 'P-' fourpl_ether_2;
fourpl_digit_2a                 : [0-9] fourpl_digit_2a | ':' fourpl_colon_2;
fourpl_colon_2                  : [0-9] fourpl_digit_2b;
fourpl_digit_2b                 : [0-9] fourpl_digit_2b | '/' fourpl_chain_3 | '\\' fourpl_chain_3 | ';' semicolon_fourpl_2 ;
fourpl_chain_3                  : [0-9] fourpl_digit_3a | 'O-' fourpl_ether_3 | 'P-' fourpl_ether_3;
fourpl_digit_3a                 : [0-9] fourpl_digit_3a | ':' fourpl_colon_3;
fourpl_colon_3                  : [0-9] fourpl_digit_3b;
fourpl_digit_3b                 : [0-9] fourpl_digit_3b | '/' fourpl_chain_4 | '\\' fourpl_chain_4  | ';' semicolon_fourpl_3;
fourpl_chain_4                  : [0-9] fourpl_digit_4a | 'O-' fourpl_ether_4 | 'P-' fourpl_ether_4;
fourpl_digit_4a                 : [0-9] fourpl_digit_4a | ':' fourpl_colon_4;
fourpl_colon_4                  : [0-9] fourpl_digit_4b;
fourpl_digit_4b                 : [0-9] fourpl_digit_4b | ';' semicolon_end | $;
fourpl_underscore_chain_2             : [0-9] fourpl_underscore_digit_2a | 'O-' fourpl_underscore_ether_2 | 'P-' fourpl_underscore_ether_2;
fourpl_underscore_digit_2a            : [0-9] fourpl_underscore_digit_2a | ':' fourpl_underscore_colon_2;
fourpl_underscore_colon_2             : [0-9] fourpl_underscore_digit_2b;
fourpl_underscore_digit_2b            : [0-9] fourpl_underscore_digit_2b | '_' fourpl_underscore_chain_3 | '-' fourpl_underscore_chain_3 | ';' semicolon_underscore_fourpl_2;
fourpl_underscore_chain_3             : [0-9] fourpl_underscore_digit_3a | 'O-' fourpl_underscore_ether_3 | 'P-' fourpl_underscore_ether_3;
fourpl_underscore_digit_3a            : [0-9] fourpl_underscore_digit_3a | ':' fourpl_underscore_colon_3;
fourpl_underscore_colon_3             : [0-9] fourpl_underscore_digit_3b;
fourpl_underscore_digit_3b            : [0-9] fourpl_underscore_digit_3b | '_' fourpl_underscore_chain_4 | '-' fourpl_underscore_chain_4  | ';' semicolon_underscore_fourpl_3;
fourpl_underscore_chain_4             : [0-9] fourpl_underscore_digit_4a | 'O-' fourpl_underscore_ether_4 | 'P-' fourpl_underscore_ether_4;
fourpl_underscore_digit_4a            : [0-9] fourpl_underscore_digit_4a | ':' fourpl_underscore_colon_4;
fourpl_underscore_colon_4             : [0-9] fourpl_underscore_digit_4b;
fourpl_underscore_digit_4b            : [0-9] fourpl_underscore_digit_4b | ';' semicolon_end | $;


fourpl_chain_1_bracket                  : [0-9] fourpl_digit_1a_bracket | 'O-' fourpl_ether_1_bracket | 'P-' fourpl_ether_1_bracket;
fourpl_digit_1a_bracket                 : [0-9] fourpl_digit_1a_bracket | ':' fourpl_colon_1_bracket;
fourpl_colon_1_bracket                  : [0-9] fourpl_digit_1b_bracket;
fourpl_digit_1b_bracket                 : [0-9] fourpl_digit_1b_bracket | '/' fourpl_chain_2_bracket | '\\' fourpl_chain_2_bracket | '_' fourpl_underscore_chain_2_bracket | '-' fourpl_underscore_chain_2_bracket | ';' semicolon_fourpl_1_bracket | ')' bracket_end;
fourpl_chain_2_bracket                  : [0-9] fourpl_digit_2a_bracket | 'O-' fourpl_ether_2_bracket | 'P-' fourpl_ether_2_bracket;
fourpl_digit_2a_bracket                 : [0-9] fourpl_digit_2a_bracket | ':' fourpl_colon_2_bracket;
fourpl_colon_2_bracket                  : [0-9] fourpl_digit_2b_bracket;
fourpl_digit_2b_bracket                 : [0-9] fourpl_digit_2b_bracket | '/' fourpl_chain_3_bracket | '\\' fourpl_chain_3_bracket | ';' semicolon_fourpl_2_bracket ;
fourpl_chain_3_bracket                  : [0-9] fourpl_digit_3a_bracket | 'O-' fourpl_ether_3_bracket | 'P-' fourpl_ether_3_bracket;
fourpl_digit_3a_bracket                 : [0-9] fourpl_digit_3a_bracket | ':' fourpl_colon_3_bracket;
fourpl_colon_3_bracket                  : [0-9] fourpl_digit_3b_bracket;
fourpl_digit_3b_bracket                 : [0-9] fourpl_digit_3b_bracket | '/' fourpl_chain_4_bracket | '\\' fourpl_chain_4_bracket | ';' semicolon_fourpl_3_bracket;
fourpl_chain_4_bracket                  : [0-9] fourpl_digit_4a_bracket | 'O-' fourpl_ether_4_bracket | 'P-' fourpl_ether_4_bracket;
fourpl_digit_4a_bracket                 : [0-9] fourpl_digit_4a_bracket | ':' fourpl_colon_4_bracket;
fourpl_colon_4_bracket                  : [0-9] fourpl_digit_4b_bracket;
fourpl_digit_4b_bracket                 : [0-9] fourpl_digit_4b_bracket | ';' semicolon_end_bracket | ')' bracket_end;
fourpl_underscore_chain_2_bracket             : [0-9] fourpl_underscore_digit_2a_bracket | 'O-' fourpl_underscore_ether_2_bracket | 'P-' fourpl_underscore_ether_2_bracket;
fourpl_underscore_digit_2a_bracket            : [0-9] fourpl_underscore_digit_2a_bracket | ':' fourpl_underscore_colon_2_bracket;
fourpl_underscore_colon_2_bracket             : [0-9] fourpl_underscore_digit_2b_bracket;
fourpl_underscore_digit_2b_bracket            : [0-9] fourpl_underscore_digit_2b_bracket | '_' fourpl_underscore_chain_3_bracket | '-' fourpl_underscore_chain_3_bracket | ';' semicolon_underscore_fourpl_2_bracket;
fourpl_underscore_chain_3_bracket             : [0-9] fourpl_underscore_digit_3a_bracket | 'O-' fourpl_underscore_ether_3_bracket | 'P-' fourpl_underscore_ether_3_bracket;
fourpl_underscore_digit_3a_bracket            : [0-9] fourpl_underscore_digit_3a_bracket | ':' fourpl_underscore_colon_3_bracket;
fourpl_underscore_colon_3_bracket             : [0-9] fourpl_underscore_digit_3b_bracket;
fourpl_underscore_digit_3b_bracket            : [0-9] fourpl_underscore_digit_3b_bracket | '_' fourpl_underscore_chain_4_bracket | '-' fourpl_underscore_chain_4_bracket  | ';' semicolon_underscore_fourpl_3_bracket;
fourpl_underscore_chain_4_bracket             : [0-9] fourpl_underscore_digit_4a_bracket | 'O-' fourpl_underscore_ether_4_bracket | 'P-' fourpl_underscore_ether_4_bracket;
fourpl_underscore_digit_4a_bracket            : [0-9] fourpl_underscore_digit_4a_bracket | ':' fourpl_underscore_colon_4_bracket;
fourpl_underscore_colon_4_bracket             : [0-9] fourpl_underscore_digit_4b_bracket;
fourpl_underscore_digit_4b_bracket            : [0-9] fourpl_underscore_digit_4b_bracket | ';' semicolon_end_bracket | ')' bracket_end;


cl_chain_1                  : [0-9] cl_digit_1a | '(' cl_chain_1_bracket | 'O-' cl_ether_1 | 'P-' cl_ether_1;
cl_digit_1a                 : [0-9] cl_digit_1a | ':' cl_colon_1;
cl_colon_1                  : [0-9] cl_digit_1b;
cl_digit_1b                 : [0-9] cl_digit_1b | ';' semicolon_end | $;
cl_chain_1_bracket                  : '1\'-['  cl_chain_1_bracket_extra | [0-9] cl_digit_1a_bracket;
cl_digit_1a_bracket                 : [0-9] cl_digit_1a_bracket | ':' cl_colon_1_bracket;
cl_colon_1_bracket                  : [0-9] cl_digit_1b_bracket;
cl_digit_1b_bracket                 : [0-9] cl_digit_1b_bracket | ';' semicolon_end_bracket | ')' bracket_end;

cl_chain_1_bracket_extra                  : [0-9] cl_digit_1a_bracket_extra | 'O-' cl_ether_1_bracket_extra | 'P-' cl_ether_1_bracket_extra;
cl_digit_1a_bracket_extra                 : [0-9] cl_digit_1a_bracket_extra | ':' cl_colon_1_bracket_extra;
cl_colon_1_bracket_extra                  : [0-9] cl_digit_1b_bracket_extra;
cl_digit_1b_bracket_extra                 : [0-9] cl_digit_1b_bracket_extra | '/' cl_chain_2_bracket_extra | '\\' cl_chain_2_bracket_extra | '_' cl_chain_2_bracket_extra  | '-' cl_chain_2_bracket_extra | ';' semicolon_cl_1;

cl_chain_2_bracket_extra                  : [0-9] cl_digit_2a_bracket_extra | 'O-' cl_ether_2_bracket_extra | 'P-' cl_ether_2_bracket_extra;
cl_digit_2a_bracket_extra                 : [0-9] cl_digit_2a_bracket_extra | ':' cl_colon_2_bracket_extra;
cl_colon_2_bracket_extra                  : [0-9] cl_digit_2b_bracket_extra;
cl_digit_2b_bracket_extra                 : [0-9] cl_digit_2b_bracket_extra | '],3\'-[' cl_chain_3_bracket_extra | ';' semicolon_cl_2 ;


cl_chain_3_bracket_extra                  : [0-9] cl_digit_3a_bracket_extra | 'O-' cl_ether_3_bracket_extra | 'P-' cl_ether_3_bracket_extra;
cl_digit_3a_bracket_extra                 : [0-9] cl_digit_3a_bracket_extra | ':' cl_colon_3_bracket_extra;
cl_colon_3_bracket_extra                  : [0-9] cl_digit_3b_bracket_extra;
cl_digit_3b_bracket_extra                 : [0-9] cl_digit_3b_bracket_extra |  '/' cl_chain_4_bracket_extra | '\\' cl_chain_4_bracket_extra | '_' cl_chain_4_bracket_extra | '-' cl_chain_4_bracket_extra | ';' semicolon_cl_3;

cl_chain_4_bracket_extra                  : [0-9] cl_digit_4a_bracket_extra | 'O-' cl_ether_4_bracket_extra | 'P-' cl_ether_4_bracket_extra;
cl_digit_4a_bracket_extra                 : [0-9] cl_digit_4a_bracket_extra | ':' cl_colon_4_bracket_extra;
cl_colon_4_bracket_extra                  : [0-9] cl_digit_4b_bracket_extra;
cl_digit_4b_bracket_extra                 : [0-9] cl_digit_4b_bracket_extra | ';' semicolon_end_extra | '])' bracket_end;




cpa_ether_1_bracket               : [0-9] cpa_digit_1a_bracket;
l_ether_1                         : [0-9] l_digit_1a;
l_ether_2                         : [0-9] l_digit_2a;
l_ether_1_bracket                 : [0-9] l_digit_1a_bracket;
l_ether_2_bracket                 : [0-9] l_digit_2a_bracket;
p_ether_1                         : [0-9] p_digit_1a;
p_ether_2                         : [0-9] p_digit_2a;
p_ether_1_bracket                 : [0-9] p_digit_1a_bracket;
p_ether_2_bracket                 : [0-9] p_digit_2a_bracket;
threepl_ether_1                   : [0-9] threepl_digit_1a;
threepl_ether_2                   : [0-9] threepl_digit_2a;
threepl_ether_3                   : [0-9] threepl_digit_3a;
threepl_underscore_ether_2        : [0-9] threepl_underscore_digit_2a;
threepl_underscore_ether_3        : [0-9] threepl_underscore_digit_3a;
threepl_ether_1_bracket           : [0-9] threepl_digit_1a_bracket;
threepl_ether_2_bracket           : [0-9] threepl_digit_2a_bracket;
threepl_ether_3_bracket           : [0-9] threepl_digit_3a_bracket;
threepl_underscore_ether_2_bracket: [0-9] threepl_underscore_digit_2a_bracket;
threepl_underscore_ether_3_bracket: [0-9] threepl_underscore_digit_3a_bracket;
fourpl_ether_1                    : [0-9] fourpl_digit_1a;
fourpl_ether_2                    : [0-9] fourpl_digit_2a;
fourpl_ether_3                    : [0-9] fourpl_digit_3a;
fourpl_ether_4                    : [0-9] fourpl_digit_4a;
fourpl_underscore_ether_2         : [0-9] fourpl_underscore_digit_2a;
fourpl_underscore_ether_3         : [0-9] fourpl_underscore_digit_3a;
fourpl_underscore_ether_4         : [0-9] fourpl_underscore_digit_4a;
fourpl_ether_1_bracket            : [0-9] fourpl_digit_1a_bracket;
fourpl_ether_2_bracket            : [0-9] fourpl_digit_2a_bracket;
fourpl_ether_3_bracket            : [0-9] fourpl_digit_3a_bracket;
fourpl_ether_4_bracket            : [0-9] fourpl_digit_4a_bracket;
fourpl_underscore_ether_2_bracket : [0-9] fourpl_underscore_digit_2a_bracket;
fourpl_underscore_ether_3_bracket : [0-9] fourpl_underscore_digit_3a_bracket;
fourpl_underscore_ether_4_bracket : [0-9] fourpl_underscore_digit_4a_bracket;
cl_ether_1                        : [0-9] cl_digit_1a;
cl_ether_1_bracket_extra          : [0-9] cl_digit_1a_bracket_extra;
cl_ether_2_bracket_extra          : [0-9] cl_digit_2a_bracket_extra;
cl_ether_3_bracket_extra          : [0-9] cl_digit_3a_bracket_extra;
cl_ether_4_bracket_extra          : [0-9] cl_digit_4a_bracket_extra;

semicolon_l                   : [0-9] oxygen_count_l;
oxygen_count_l                : [0-9] oxygen_count_l | '/' l_chain_2 | '\\' l_chain_2 | '_' l_chain_2 | '-' l_chain_2 | $;
semicolon_l_bracket                   : [0-9] oxygen_count_l_bracket;
oxygen_count_l_bracket                : [0-9] oxygen_count_l_bracket | '/' l_chain_2_bracket | '\\' l_chain_2_bracket | '_' l_chain_2_bracket | '-' l_chain_2_bracket | ')' bracket_end;

semicolon_p                   : [0-9] oxygen_count_p;
oxygen_count_p                : [0-9] oxygen_count_p | '/' p_chain_2 | '\\' p_chain_2 | '_' p_chain_2 | '-' p_chain_2 | $;
semicolon_p_bracket                   : [0-9] oxygen_count_p_bracket;
oxygen_count_p_bracket                : [0-9] oxygen_count_p_bracket | '/' p_chain_2_bracket | '\\' p_chain_2_bracket | '_' p_chain_2_bracket | '-' p_chain_2_bracket | ')' bracket_end;

semicolon_threepl_1                   : [0-9] oxygen_count_threepl_1;
oxygen_count_threepl_1                : [0-9] oxygen_count_threepl_1 | '/' threepl_chain_2 | '\\' threepl_chain_2 | '_' threepl_underscore_chain_2 | '-' threepl_underscore_chain_2 | $;
semicolon_threepl_2                   : [0-9] oxygen_count_threepl_2;
oxygen_count_threepl_2                : [0-9] oxygen_count_threepl_2 | '/' threepl_chain_3 | '\\' threepl_chain_3;
semicolon_underscore_threepl_2        : [0-9] oxygen_count_underscore_threepl_2;
oxygen_count_underscore_threepl_2     : [0-9] oxygen_count_underscore_threepl_2 | '_' threepl_underscore_chain_3 | '-' threepl_underscore_chain_3 ;
semicolon_threepl_1_bracket                   : [0-9] oxygen_count_threepl_1_bracket;
oxygen_count_threepl_1_bracket                : [0-9] oxygen_count_threepl_1_bracket | '/' threepl_chain_2_bracket | '\\' threepl_chain_2_bracket | '_' threepl_underscore_chain_2_bracket | '-' threepl_underscore_chain_2_bracket | ')' bracket_end;
semicolon_threepl_2_bracket                   : [0-9] oxygen_count_threepl_2_bracket;
oxygen_count_threepl_2_bracket                : [0-9] oxygen_count_threepl_2_bracket | '/' threepl_chain_3_bracket | '\\' threepl_chain_3_bracket;
semicolon_underscore_threepl_2_bracket        : [0-9] oxygen_count_underscore_threepl_2_bracket;
oxygen_count_underscore_threepl_2_bracket     : [0-9] oxygen_count_underscore_threepl_2_bracket | '_' threepl_underscore_chain_3_bracket | '-' threepl_underscore_chain_3_bracket;

semicolon_fourpl_1                   : [0-9] oxygen_count_fourpl_1;
oxygen_count_fourpl_1                : [0-9] oxygen_count_fourpl_1 | '/' fourpl_chain_2 | '\\' fourpl_chain_2 | '_' fourpl_underscore_chain_2 | '-' fourpl_underscore_chain_2 | $;
semicolon_fourpl_2                   : [0-9] oxygen_count_fourpl_2;
oxygen_count_fourpl_2                : [0-9] oxygen_count_fourpl_2 | '/' fourpl_chain_3 | '\\' fourpl_chain_3;
semicolon_fourpl_3                   : [0-9] oxygen_count_fourpl_3;
oxygen_count_fourpl_3                : [0-9] oxygen_count_fourpl_3 | '/' fourpl_chain_4 | '\\' fourpl_chain_4;
semicolon_underscore_fourpl_2        : [0-9] oxygen_count_underscore_fourpl_2;
oxygen_count_underscore_fourpl_2     : [0-9] oxygen_count_underscore_fourpl_2 | '_' fourpl_underscore_chain_3 | '-' fourpl_underscore_chain_3 ;
semicolon_underscore_fourpl_3        : [0-9] oxygen_count_underscore_fourpl_3;
oxygen_count_underscore_fourpl_3     : [0-9] oxygen_count_underscore_fourpl_3 | '_' fourpl_underscore_chain_4 | '-' fourpl_underscore_chain_4 ;
semicolon_fourpl_1_bracket                   : [0-9] oxygen_count_fourpl_1_bracket;
oxygen_count_fourpl_1_bracket                : [0-9] oxygen_count_fourpl_1_bracket | '/' fourpl_chain_2_bracket | '\\' fourpl_chain_2_bracket | '_' fourpl_underscore_chain_2_bracket | '-' fourpl_underscore_chain_2_bracket | ')' bracket_end;
semicolon_fourpl_2_bracket                   : [0-9] oxygen_count_fourpl_2_bracket;
oxygen_count_fourpl_2_bracket                : [0-9] oxygen_count_fourpl_2_bracket | '/' fourpl_chain_3_bracket | '\\' fourpl_chain_3_bracket;
semicolon_fourpl_3_bracket                   : [0-9] oxygen_count_fourpl_3_bracket;
oxygen_count_fourpl_3_bracket                : [0-9] oxygen_count_fourpl_3_bracket | '/' fourpl_chain_4_bracket | '\\' fourpl_chain_4_bracket;
semicolon_underscore_fourpl_2_bracket        : [0-9] oxygen_count_underscore_fourpl_2_bracket;
oxygen_count_underscore_fourpl_2_bracket     : [0-9] oxygen_count_underscore_fourpl_2_bracket | '_' fourpl_underscore_chain_3_bracket | '-' fourpl_underscore_chain_3_bracket;
semicolon_underscore_fourpl_3_bracket        : [0-9] oxygen_count_underscore_fourpl_3_bracket;
oxygen_count_underscore_fourpl_3_bracket     : [0-9] oxygen_count_underscore_fourpl_3_bracket | '_' fourpl_underscore_chain_4_bracket | '-' fourpl_underscore_chain_4_bracket;

semicolon_cl_1                              : [0-9] oxygen_count_cl_1;
oxygen_count_cl_1                           : [0-9] oxygen_count_cl_1 | '/' cl_chain_2_bracket_extra | '\\' cl_chain_2_bracket_extra | '_' cl_chain_2_bracket_extra  | '-' cl_chain_2_bracket_extra;
semicolon_cl_2                              : [0-9] oxygen_count_cl_2;
oxygen_count_cl_2                           : [0-9] oxygen_count_cl_2 |'],3\'-[' cl_chain_3_bracket_extra;
semicolon_cl_3                              : [0-9] oxygen_count_cl_3;
oxygen_count_cl_3                           : [0-9] oxygen_count_cl_3 | '/' cl_chain_4_bracket_extra | '\\' cl_chain_4_bracket_extra | '_' cl_chain_4_bracket_extra | '-' cl_chain_4_bracket_extra;


semicolon_end                    : [0-9] oxygen_count_end;
oxygen_count_end                 : [0-9] oxygen_count_end | $;
semicolon_end_bracket            : [0-9] oxygen_count_end_bracket;
oxygen_count_end_bracket         : [0-9] oxygen_count_end_bracket | ')' bracket_end;
semicolon_end_extra              : [0-9] oxygen_count_end_extra;
oxygen_count_end_extra           : [0-9] oxygen_count_end_extra | '])' bracket_end;

bracket_end                 : $;
$                           : EOF;


// Basic Lexer Tokens
WHITESPACE                  : [ \t]+ -> skip ;
NEWLINE                     : [\r\n]+ -> skip ;
