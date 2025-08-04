CODE	SEGMENT
	ASSUME	CS:CODE,DS:CODE,ES:CODE,SS:CODE
	;
PPIC_C EQU     1fH
PPIC   EQU     1dH
PPIB   EQU     1bH
PPIA   EQU     19H
KEY EQU 01H		
	ORG	1000H
	MOV AL,10000000B
	OUT PPIC_C,AL
	;
	MOV AL,11111111B
	OUT PPIA,AL
	;
        MOV AL,0000000B
        OUT PPIC,AL
           START  : CALL SCAN
           MOV AL,BYTE PTR KPUF
            CMP AL,01H
            JNE START
          L2: MOV BX,20
         MOV  AL,11101110B
         L1: OUT PPIB,AL
         CALL TIMER
         ROR AL,1
         DEC BX
         JNZ L1
         JMP START


        ;
        SCAN:IN AL,KEY
        TEST AL,80H
        JNZ SCAN
        TEST AL,10H
        JNZ SCAN
        AND AL,00001111B
        MOV BYTE PTR KPUF,AL
        OUT KEY,AL
           RET
        INT 3
        ;
TIMER: MOV CX,0
TIMER1: NOP
        NOP
        NOP
        NOP
        LOOP TIMER1
        RET
        ;
        KPUF: DB 1

CODE	ENDS
	END
