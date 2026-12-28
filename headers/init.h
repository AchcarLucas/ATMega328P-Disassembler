packet_instructions *init_instructions() {
    packet_instructions *p_inst = new packet_instructions;

    // As posições que sobram no fim ficam como "None" e viram .WORD
    p_inst->len = 136;
    p_inst->s = new s_instructions[p_inst->len];

    s_instructions *p = p_inst->s;

    for(short int i = 0; i < p_inst->len; ++i) {
        p[i].mnemonic = "None";
        p[i].func_name = "None"; p[i].mnemonic = "None";
        p[i].mask = "xxxx xxxx xxxx xxxx";

        p[i].c_16 = &CheckNull;
        p[i].c_32 = &CheckNull;

        p[i].e_16 = &E_NONE_16;
        p[i].e_32 = &E_NONE_32;
    }

    short int i = 0;

    // First test 32 bits opcode
    p[i].func_name = "LDS_32"; p[i].mnemonic = "LDS"; p[i].mask = LDS_32_MASK; p[i].c_32 = &Check_LDS_32; p[i].e_32 = &E_LDS_32; ++i;
    p[i].func_name = "JMP"; p[i].mnemonic = "JMP"; p[i].mask = JMP_MASK; p[i].c_32 = &Check_JMP; p[i].e_32 = &E_JMP; ++i;
    p[i].func_name = "CALL"; p[i].mnemonic = "CALL"; p[i].mask = CALL_MASK; p[i].c_32 = &Check_CALL; p[i].e_32 = &E_CALL; ++i;
    p[i].func_name = "STS_32"; p[i].mnemonic = "STS"; p[i].mask = STS_32_MASK; p[i].c_32 = &Check_STS_32; p[i].e_32 = &E_STS_32; ++i;

    p[i].func_name = "ADC"; p[i].mnemonic = "ADC"; p[i].mask = ADC_MASK; p[i].c_16 = &Check_ADC; p[i].e_16 = &E_ADC; ++i;
    p[i].func_name = "ADD"; p[i].mnemonic = "ADD"; p[i].mask = ADD_MASK; p[i].c_16 = &Check_ADD; p[i].e_16 = &E_ADD; ++i;
    p[i].func_name = "AND"; p[i].mnemonic = "AND"; p[i].mask = AND_MASK; p[i].c_16 = &Check_AND; p[i].e_16 = &E_AND; ++i;
    p[i].func_name = "ANDI"; p[i].mnemonic = "ANDI"; p[i].mask = ANDI_MASK; p[i].c_16 = &Check_ANDI; p[i].e_16 = &E_ANDI; ++i;
    p[i].func_name = "ASR"; p[i].mnemonic = "ASR"; p[i].mask = ASR_MASK; p[i].c_16 = &Check_ASR; p[i].e_16 = &E_ASR; ++i;
    p[i].func_name = "BLD"; p[i].mnemonic = "BLD"; p[i].mask = BLD_MASK; p[i].c_16 = &Check_BLD; p[i].e_16 = &E_BLD; ++i;
    p[i].func_name = "BRBC"; p[i].mnemonic = "BRBC"; p[i].mask = BRBC_MASK; p[i].c_16 = &Check_BRBC; p[i].e_16 = &E_BRBC; ++i;
    p[i].func_name = "BRBS"; p[i].mnemonic = "BRBS"; p[i].mask = BRBS_MASK; p[i].c_16 = &Check_BRBS; p[i].e_16 = &E_BRBS; ++i;
    p[i].func_name = "BREAK"; p[i].mnemonic = "BREAK"; p[i].mask = BREAK_MASK; p[i].c_16 = &Check_BREAK; p[i].e_16 = &E_BREAK; ++i;
    p[i].func_name = "BST"; p[i].mnemonic = "BST"; p[i].mask = BST_MASK; p[i].c_16 = &Check_BST; p[i].e_16 = &E_BST; ++i;
    p[i].func_name = "CBI"; p[i].mnemonic = "CBI"; p[i].mask = CBI_MASK; p[i].c_16 = &Check_CBI; p[i].e_16 = &E_CBI; ++i;
    p[i].func_name = "CLC"; p[i].mnemonic = "CLC"; p[i].mask = CLC_MASK; p[i].c_16 = &Check_CLC; p[i].e_16 = &E_CLC; ++i;
    p[i].func_name = "CLH"; p[i].mnemonic = "CLH"; p[i].mask = CLH_MASK; p[i].c_16 = &Check_CLH; p[i].e_16 = &E_CLH; ++i;
    p[i].func_name = "CLI"; p[i].mnemonic = "CLI"; p[i].mask = CLI_MASK; p[i].c_16 = &Check_CLI; p[i].e_16 = &E_CLI; ++i;
    p[i].func_name = "CLN"; p[i].mnemonic = "CLN"; p[i].mask = CLN_MASK; p[i].c_16 = &Check_CLN; p[i].e_16 = &E_CLN; ++i;
    p[i].func_name = "CLS"; p[i].mnemonic = "CLS"; p[i].mask = CLS_MASK; p[i].c_16 = &Check_CLS; p[i].e_16 = &E_CLS; ++i;
    p[i].func_name = "CLT"; p[i].mnemonic = "CLT"; p[i].mask = CLT_MASK; p[i].c_16 = &Check_CLT; p[i].e_16 = &E_CLT; ++i;
    p[i].func_name = "CLV"; p[i].mnemonic = "CLV"; p[i].mask = CLV_MASK; p[i].c_16 = &Check_CLV; p[i].e_16 = &E_CLV; ++i;
    p[i].func_name = "CLZ"; p[i].mnemonic = "CLZ"; p[i].mask = CLZ_MASK; p[i].c_16 = &Check_CLZ; p[i].e_16 = &E_CLZ; ++i;
    p[i].func_name = "COM"; p[i].mnemonic = "COM"; p[i].mask = COM_MASK; p[i].c_16 = &Check_COM; p[i].e_16 = &E_COM; ++i;
    p[i].func_name = "CP"; p[i].mnemonic = "CP"; p[i].mask = CP_MASK; p[i].c_16 = &Check_CP; p[i].e_16 = &E_CP; ++i;
    p[i].func_name = "CPC"; p[i].mnemonic = "CPC"; p[i].mask = CPC_MASK; p[i].c_16 = &Check_CPC; p[i].e_16 = &E_CPC; ++i;
    p[i].func_name = "CPI"; p[i].mnemonic = "CPI"; p[i].mask = CPI_MASK; p[i].c_16 = &Check_CPI; p[i].e_16 = &E_CPI; ++i;
    p[i].func_name = "CPSE"; p[i].mnemonic = "CPSE"; p[i].mask = CPSE_MASK; p[i].c_16 = &Check_CPSE; p[i].e_16 = &E_CPSE; ++i;
    p[i].func_name = "DEC"; p[i].mnemonic = "DEC"; p[i].mask = DEC_MASK; p[i].c_16 = &Check_DEC; p[i].e_16 = &E_DEC; ++i;
    p[i].func_name = "EOR"; p[i].mnemonic = "EOR"; p[i].mask = EOR_MASK; p[i].c_16 = &Check_EOR; p[i].e_16 = &E_EOR; ++i;
    p[i].func_name = "FMUL"; p[i].mnemonic = "FMUL"; p[i].mask = FMUL_MASK; p[i].c_16 = &Check_FMUL; p[i].e_16 = &E_FMUL; ++i;
    p[i].func_name = "FMULS"; p[i].mnemonic = "FMULS"; p[i].mask = FMULS_MASK; p[i].c_16 = &Check_FMULS; p[i].e_16 = &E_FMULS; ++i;
    p[i].func_name = "FMULSU"; p[i].mnemonic = "FMULSU"; p[i].mask = FMULSU_MASK; p[i].c_16 = &Check_FMULSU; p[i].e_16 = &E_FMULSU; ++i;
    p[i].func_name = "ICALL"; p[i].mnemonic = "ICALL"; p[i].mask = ICALL_MASK; p[i].c_16 = &Check_ICALL; p[i].e_16 = &E_ICALL; ++i;
    p[i].func_name = "IJMP"; p[i].mnemonic = "IJMP"; p[i].mask = IJMP_MASK; p[i].c_16 = &Check_IJMP; p[i].e_16 = &E_IJMP; ++i;
    p[i].func_name = "IN"; p[i].mnemonic = "IN"; p[i].mask = IN_MASK; p[i].c_16 = &Check_IN; p[i].e_16 = &E_IN; ++i;
    p[i].func_name = "INC"; p[i].mnemonic = "INC"; p[i].mask = INC_MASK; p[i].c_16 = &Check_INC; p[i].e_16 = &E_INC; ++i;
    p[i].func_name = "LD_X_I"; p[i].mnemonic = "LD"; p[i].mask = LD_X_I_MASK; p[i].c_16 = &Check_LD_X_I; p[i].e_16 = &E_LD_X_I; ++i;
    p[i].func_name = "LD_X_II"; p[i].mnemonic = "LD"; p[i].mask = LD_X_II_MASK; p[i].c_16 = &Check_LD_X_II; p[i].e_16 = &E_LD_X_II; ++i;
    p[i].func_name = "LD_X_III"; p[i].mnemonic = "LD"; p[i].mask = LD_X_III_MASK; p[i].c_16 = &Check_LD_X_III; p[i].e_16 = &E_LD_X_III; ++i;
    p[i].func_name = "LD_Y_I"; p[i].mnemonic = "LD"; p[i].mask = LD_Y_I_MASK; p[i].c_16 = &Check_LD_Y_I; p[i].e_16 = &E_LD_Y_I; ++i;
    p[i].func_name = "LD_Y_II"; p[i].mnemonic = "LD"; p[i].mask = LD_Y_II_MASK; p[i].c_16 = &Check_LD_Y_II; p[i].e_16 = &E_LD_Y_II; ++i;
    p[i].func_name = "LD_Y_III"; p[i].mnemonic = "LD"; p[i].mask = LD_Y_III_MASK; p[i].c_16 = &Check_LD_Y_III; p[i].e_16 = &E_LD_Y_III; ++i;
    p[i].func_name = "LD_Y_IV"; p[i].mnemonic = "LDD"; p[i].mask = LD_Y_IV_MASK; p[i].c_16 = &Check_LD_Y_IV; p[i].e_16 = &E_LD_Y_IV; ++i;
    p[i].func_name = "LD_Z_I"; p[i].mnemonic = "LD"; p[i].mask = LD_Z_I_MASK; p[i].c_16 = &Check_LD_Z_I; p[i].e_16 = &E_LD_Z_I; ++i;
    p[i].func_name = "LD_Z_II"; p[i].mnemonic = "LD"; p[i].mask = LD_Z_II_MASK; p[i].c_16 = &Check_LD_Z_II; p[i].e_16 = &E_LD_Z_II; ++i;
    p[i].func_name = "LD_Z_III"; p[i].mnemonic = "LD"; p[i].mask = LD_Z_III_MASK; p[i].c_16 = &Check_LD_Z_III; p[i].e_16 = &E_LD_Z_III; ++i;
    p[i].func_name = "LD_Z_IV"; p[i].mnemonic = "LDD"; p[i].mask = LD_Z_IV_MASK; p[i].c_16 = &Check_LD_Z_IV; p[i].e_16 = &E_LD_Z_IV; ++i;
    p[i].func_name = "LDI"; p[i].mnemonic = "LDI"; p[i].mask = LDI_MASK; p[i].c_16 = &Check_LDI; p[i].e_16 = &E_LDI; ++i;
    p[i].func_name = "LPM_I"; p[i].mnemonic = "LPM"; p[i].mask = LPM_I_MASK; p[i].c_16 = &Check_LPM_I; p[i].e_16 = &E_LPM_I; ++i;
    p[i].func_name = "LPM_II"; p[i].mnemonic = "LPM"; p[i].mask = LPM_II_MASK; p[i].c_16 = &Check_LPM_II; p[i].e_16 = &E_LPM_II; ++i;
    p[i].func_name = "LPM_III"; p[i].mnemonic = "LPM"; p[i].mask = LPM_III_MASK; p[i].c_16 = &Check_LPM_III; p[i].e_16 = &E_LPM_III; ++i;

    p[i].func_name = "LSR"; p[i].mnemonic = "LSR"; p[i].mask = LSR_MASK; p[i].c_16 = &Check_LSR; p[i].e_16 = &E_LSR; ++i;
    p[i].func_name = "MOV"; p[i].mnemonic = "MOV"; p[i].mask = MOV_MASK; p[i].c_16 = &Check_MOV; p[i].e_16 = &E_MOV; ++i;
    p[i].func_name = "MOVW"; p[i].mnemonic = "MOVW"; p[i].mask = MOVW_MASK; p[i].c_16 = &Check_MOVW; p[i].e_16 = &E_MOVW; ++i;
    p[i].func_name = "MUL"; p[i].mnemonic = "MUL"; p[i].mask = MUL_MASK; p[i].c_16 = &Check_MUL; p[i].e_16 = &E_MUL; ++i;
    p[i].func_name = "MULS"; p[i].mnemonic = "MULS"; p[i].mask = MULS_MASK; p[i].c_16 = &Check_MULS; p[i].e_16 = &E_MULS; ++i;
    p[i].func_name = "MULSU"; p[i].mnemonic = "MULSU"; p[i].mask = MULSU_MASK; p[i].c_16 = &Check_MULSU; p[i].e_16 = &E_MULSU; ++i;
    p[i].func_name = "NEG"; p[i].mnemonic = "NEG"; p[i].mask = NEG_MASK; p[i].c_16 = &Check_NEG; p[i].e_16 = &E_NEG; ++i;

    p[i].func_name = "NOP"; p[i].mnemonic = "NOP"; p[i].mask = NOP_MASK; p[i].c_16 = &Check_NOP; p[i].e_16 = &E_NOP; ++i;
    p[i].func_name = "OR"; p[i].mnemonic = "OR"; p[i].mask = OR_MASK; p[i].c_16 = &Check_OR; p[i].e_16 = &E_OR; ++i;
    p[i].func_name = "ORI"; p[i].mnemonic = "ORI"; p[i].mask = ORI_MASK; p[i].c_16 = &Check_ORI; p[i].e_16 = &E_ORI; ++i;
    p[i].func_name = "OUT"; p[i].mnemonic = "OUT"; p[i].mask = OUT_MASK; p[i].c_16 = &Check_OUT; p[i].e_16 = &E_OUT; ++i;
    p[i].func_name = "POP"; p[i].mnemonic = "POP"; p[i].mask = POP_MASK; p[i].c_16 = &Check_POP; p[i].e_16 = &E_POP; ++i;
    p[i].func_name = "PUSH"; p[i].mnemonic = "PUSH"; p[i].mask = PUSH_MASK; p[i].c_16 = &Check_PUSH; p[i].e_16 = &E_PUSH; ++i;
    p[i].func_name = "RCALL"; p[i].mnemonic = "RCALL"; p[i].mask = RCALL_MASK; p[i].c_16 = &Check_RCALL; p[i].e_16 = &E_RCALL; ++i;
    p[i].func_name = "RET"; p[i].mnemonic = "RET"; p[i].mask = RET_MASK; p[i].c_16 = &Check_RET; p[i].e_16 = &E_RET; ++i;
    p[i].func_name = "RETI"; p[i].mnemonic = "RETI"; p[i].mask = RETI_MASK; p[i].c_16 = &Check_RETI; p[i].e_16 = &E_RETI; ++i;
    p[i].func_name = "RJMP"; p[i].mnemonic = "RJMP"; p[i].mask = RJMP_MASK; p[i].c_16 = &Check_RJMP; p[i].e_16 = &E_RJMP; ++i;

    p[i].func_name = "ROR"; p[i].mnemonic = "ROR"; p[i].mask = ROR_MASK; p[i].c_16 = &Check_ROR; p[i].e_16 = &E_ROR; ++i;
    p[i].func_name = "SBC"; p[i].mnemonic = "SBC"; p[i].mask = SBC_MASK; p[i].c_16 = &Check_SBC; p[i].e_16 = &E_SBC; ++i;
    p[i].func_name = "SBCI"; p[i].mnemonic = "SBCI"; p[i].mask = SBCI_MASK; p[i].c_16 = &Check_SBCI; p[i].e_16 = &E_SBCI; ++i;
    p[i].func_name = "SBI"; p[i].mnemonic = "SBI"; p[i].mask = SBI_MASK; p[i].c_16 = &Check_SBI; p[i].e_16 = &E_SBI; ++i;
    p[i].func_name = "SBIC"; p[i].mnemonic = "SBIC"; p[i].mask = SBIC_MASK; p[i].c_16 = &Check_SBIC; p[i].e_16 = &E_SBIC; ++i;
    p[i].func_name = "SBIS"; p[i].mnemonic = "SBIS"; p[i].mask = SBIS_MASK; p[i].c_16 = &Check_SBIS; p[i].e_16 = &E_SBIS; ++i;
    p[i].func_name = "ADIW"; p[i].mnemonic = "ADIW"; p[i].mask = ADIW_MASK; p[i].c_16 = &Check_ADIW; p[i].e_16 = &E_ADIW; ++i;
    p[i].func_name = "SBIW"; p[i].mnemonic = "SBIW"; p[i].mask = SBIW_MASK; p[i].c_16 = &Check_SBIW; p[i].e_16 = &E_SBIW; ++i;

    p[i].func_name = "SBRC"; p[i].mnemonic = "SBRC"; p[i].mask = SBRC_MASK; p[i].c_16 = &Check_SBRC; p[i].e_16 = &E_SBRC; ++i;
    p[i].func_name = "SBRS"; p[i].mnemonic = "SBRS"; p[i].mask = SBRS_MASK; p[i].c_16 = &Check_SBRS; p[i].e_16 = &E_SBRS; ++i;
    p[i].func_name = "SEC"; p[i].mnemonic = "SEC"; p[i].mask = SEC_MASK; p[i].c_16 = &Check_SEC; p[i].e_16 = &E_SEC; ++i;
    p[i].func_name = "SEH"; p[i].mnemonic = "SEH"; p[i].mask = SEH_MASK; p[i].c_16 = &Check_SEH; p[i].e_16 = &E_SEH; ++i;
    p[i].func_name = "SEI"; p[i].mnemonic = "SEI"; p[i].mask = SEI_MASK; p[i].c_16 = &Check_SEI; p[i].e_16 = &E_SEI; ++i;
    p[i].func_name = "SEN"; p[i].mnemonic = "SEN"; p[i].mask = SEN_MASK; p[i].c_16 = &Check_SEN; p[i].e_16 = &E_SEN; ++i;
    p[i].func_name = "SES"; p[i].mnemonic = "SES"; p[i].mask = SES_MASK; p[i].c_16 = &Check_SES; p[i].e_16 = &E_SES; ++i;
    p[i].func_name = "SET"; p[i].mnemonic = "SET"; p[i].mask = SET_MASK; p[i].c_16 = &Check_SET; p[i].e_16 = &E_SET; ++i;
    p[i].func_name = "SEV"; p[i].mnemonic = "SEV"; p[i].mask = SEV_MASK; p[i].c_16 = &Check_SEV; p[i].e_16 = &E_SEV; ++i;
    p[i].func_name = "SEZ"; p[i].mnemonic = "SEZ"; p[i].mask = SEZ_MASK; p[i].c_16 = &Check_SEZ; p[i].e_16 = &E_SEZ; ++i;
    p[i].func_name = "SLEEP"; p[i].mnemonic = "SLEEP"; p[i].mask = SLEEP_MASK; p[i].c_16 = &Check_SLEEP; p[i].e_16 = &E_SLEEP; ++i;
    p[i].func_name = "SPM_I_II_III"; p[i].mnemonic = "SPM"; p[i].mask = SPM_I_II_III_MASK; p[i].c_16 = &Check_SPM_I_II_III; p[i].e_16 = &E_SPM_I_II_III; ++i;
    p[i].func_name = "SPM_IV_V_VI"; p[i].mnemonic = "SPM"; p[i].mask = SPM_IV_V_VI_MASK; p[i].c_16 = &Check_SPM_IV_V_VI; p[i].e_16 = &E_SPM_IV_V_VI; ++i;
    p[i].func_name = "ST_X_I"; p[i].mnemonic = "ST"; p[i].mask = ST_X_I_MASK; p[i].c_16 = &Check_ST_X_I; p[i].e_16 = &E_ST_X_I; ++i;
    p[i].func_name = "ST_X_II"; p[i].mnemonic = "ST"; p[i].mask = ST_X_II_MASK; p[i].c_16 = &Check_ST_X_II; p[i].e_16 = &E_ST_X_II; ++i;
    p[i].func_name = "ST_X_III"; p[i].mnemonic = "ST"; p[i].mask = ST_X_III_MASK; p[i].c_16 = &Check_ST_X_III; p[i].e_16 = &E_ST_X_III; ++i;

    p[i].func_name = "STD_Y_I"; p[i].mnemonic = "ST"; p[i].mask = STD_Y_I_MASK; p[i].c_16 = &Check_STD_Y_I; p[i].e_16 = &E_STD_Y_I; ++i;
    p[i].func_name = "STD_Y_II"; p[i].mnemonic = "ST"; p[i].mask = STD_Y_II_MASK; p[i].c_16 = &Check_STD_Y_II; p[i].e_16 = &E_STD_Y_II; ++i;
    p[i].func_name = "STD_Y_III"; p[i].mnemonic = "ST"; p[i].mask = STD_Y_III_MASK; p[i].c_16 = &Check_STD_Y_III; p[i].e_16 = &E_STD_Y_III; ++i;
    p[i].func_name = "STD_Y_IV"; p[i].mnemonic = "STD"; p[i].mask = STD_Y_IV_MASK; p[i].c_16 = &Check_STD_Y_IV; p[i].e_16 = &E_STD_Y_IV; ++i;

    p[i].func_name = "STD_Z_I"; p[i].mnemonic = "ST"; p[i].mask = STD_Z_I_MASK; p[i].c_16 = &Check_STD_Z_I; p[i].e_16 = &E_STD_Z_I; ++i;
    p[i].func_name = "STD_Z_II"; p[i].mnemonic = "ST"; p[i].mask = STD_Z_II_MASK; p[i].c_16 = &Check_STD_Z_II; p[i].e_16 = &E_STD_Z_II; ++i;
    p[i].func_name = "STD_Z_III"; p[i].mnemonic = "ST"; p[i].mask = STD_Z_III_MASK; p[i].c_16 = &Check_STD_Z_III; p[i].e_16 = &E_STD_Z_III; ++i;
    p[i].func_name = "STD_Z_IV"; p[i].mnemonic = "STD"; p[i].mask = STD_Z_IV_MASK; p[i].c_16 = &Check_STD_Z_IV; p[i].e_16 = &E_STD_Z_IV; ++i;

    p[i].func_name = "SUB"; p[i].mnemonic = "SUB"; p[i].mask = SUB_MASK; p[i].c_16 = &Check_SUB; p[i].e_16 = &E_SUB; ++i;
    p[i].func_name = "SUBI"; p[i].mnemonic = "SUBI"; p[i].mask = SUBI_MASK; p[i].c_16 = &Check_SUBI; p[i].e_16 = &E_SUBI; ++i;
    p[i].func_name = "SWAP"; p[i].mnemonic = "SWAP"; p[i].mask = SWAP_MASK; p[i].c_16 = &Check_SWAP; p[i].e_16 = &E_SWAP; ++i;
    p[i].func_name = "WDR"; p[i].mnemonic = "WDR"; p[i].mask = WDR_MASK; p[i].c_16 = &Check_WDR; p[i].e_16 = &E_WDR; ++i;

    // Formas genéricas: só depois das específicas (CLI, SEI etc.)
    p[i].func_name = "BCLR"; p[i].mnemonic = "BCLR"; p[i].mask = BCLR_MASK; p[i].c_16 = &Check_BCLR; p[i].e_16 = &E_BCLR; ++i;
    p[i].func_name = "BSET"; p[i].mnemonic = "BSET"; p[i].mask = BSET_MASK; p[i].c_16 = &Check_BSET; p[i].e_16 = &E_BSET; ++i;

    // Existem no manual, mas não no ATmega328P (Datasheet, páginas 281 a 284)
    p[i].func_name = "DES"; p[i].mnemonic = "DES"; p[i].mask = DES_MASK; p[i].c_16 = &Check_DES; p[i].e_16 = &E_DES; ++i;
    p[i].func_name = "EICALL"; p[i].mnemonic = "EICALL"; p[i].mask = EICALL_MASK; p[i].c_16 = &Check_EICALL; p[i].e_16 = &E_EICALL; ++i;
    p[i].func_name = "EIJMP"; p[i].mnemonic = "EIJMP"; p[i].mask = EIJMP_MASK; p[i].c_16 = &Check_EIJMP; p[i].e_16 = &E_EIJMP; ++i;
    p[i].func_name = "ELPM_I"; p[i].mnemonic = "ELPM"; p[i].mask = ELPM_I_MASK; p[i].c_16 = &Check_ELPM_I; p[i].e_16 = &E_ELPM_I; ++i;
    p[i].func_name = "ELPM_II"; p[i].mnemonic = "ELPM"; p[i].mask = ELPM_II_MASK; p[i].c_16 = &Check_ELPM_II; p[i].e_16 = &E_ELPM_II; ++i;
    p[i].func_name = "ELPM_III"; p[i].mnemonic = "ELPM"; p[i].mask = ELPM_III_MASK; p[i].c_16 = &Check_ELPM_III; p[i].e_16 = &E_ELPM_III; ++i;
    p[i].func_name = "LAC"; p[i].mnemonic = "LAC"; p[i].mask = LAC_MASK; p[i].c_16 = &Check_LAC; p[i].e_16 = &E_LAC; ++i;
    p[i].func_name = "LAS"; p[i].mnemonic = "LAS"; p[i].mask = LAS_MASK; p[i].c_16 = &Check_LAS; p[i].e_16 = &E_LAS; ++i;
    p[i].func_name = "LAT"; p[i].mnemonic = "LAT"; p[i].mask = LAT_MASK; p[i].c_16 = &Check_LAT; p[i].e_16 = &E_LAT; ++i;
    p[i].func_name = "XCH"; p[i].mnemonic = "XCH"; p[i].mask = XCH_MASK; p[i].c_16 = &Check_XCH; p[i].e_16 = &E_XCH; ++i;

    // As máscaras são escritas com espaços só para facilitar a leitura
    for(short int j = 0; j < p_inst->len; ++j)
        p[j].mask.erase(std::remove(p[j].mask.begin(), p[j].mask.end(), ' '), p[j].mask.end());

    return p_inst;
}
