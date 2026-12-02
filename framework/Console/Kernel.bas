37000 REM ===== framework/Console/Kernel.bas ===== LINES 37000-37999
37010 REM basictisan runs this very program with BASICTISAN_COMMAND set.
37020 IF MODE$ = "migrate" THEN GOSUB 38000: RETURN
37030 IF MODE$ = "db:seed" THEN GOSUB 60000: RETURN
37040 IF MODE$ = "route:list" THEN 37100
37050 IF MODE$ = "inspire" THEN 37300
37060 PRINT "?SYNTAX ERROR": END 1
37100 REM ---- route:list
37110 PRINT: RF% = 1: RESTORE 10110: PFX$ = ""
37120 READ RM$, RU$, RW$, RA$: IF RM$ = "*" THEN 37150
37130 S$ = PFX$ + RU$: PRINT "  "; LEFT$(RM$ + "      ", 6); S$; " "; STRING$(40 - LEN(S$) - LEN(RA$), "."); " "; RA$; "  ["; RW$; "]"
37140 GOTO 37120
37150 IF RF% = 1 THEN RF% = 2: RESTORE 11110: PFX$ = "/api": GOTO 37120
37160 PRINT: RETURN
37300 REM ---- inspire
37310 RANDOMIZE TIMER: N% = INT(RND * 8) + 1: RESTORE 37400
37320 FOR I% = 1 TO N%: READ IQ$: NEXT I%
37330 PRINT: PRINT "  "; IQ$: PRINT: RETURN
37400 DATA "GOTO considered helpful."
37410 DATA "Ship confidently. Understand optionally."
37420 DATA "There is no namespace collision a RENUM cannot fix."
37430 DATA "Leave gaps of ten. Your future self will need line 2015."
37440 DATA "A subroutine is just a function that forgot its name."
37450 DATA "Every program is a monolith if you number the lines."
37460 DATA "DATA was the original seeder."
37470 DATA "READY."
