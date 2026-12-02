35000 REM ===== framework/Support/Str.bas ===== LINES 35000-35999
35010 REM ---- urldecode(S$) -> R$
35020 R$ = "": SI% = 1
35030 IF SI% > LEN(S$) THEN RETURN
35040 SC$ = MID$(S$, SI%, 1)
35050 IF SC$ = "+" THEN R$ = R$ + " ": SI% = SI% + 1: GOTO 35030
35060 IF SC$ = "%" AND SI% + 2 <= LEN(S$) THEN R$ = R$ + CHR$(VAL("&H" + MID$(S$, SI% + 1, 2))): SI% = SI% + 3: GOTO 35030
35070 R$ = R$ + SC$: SI% = SI% + 1: GOTO 35030
35100 REM ---- e(S$) -> R$: htmlspecialchars, the BASIC way
35110 R$ = ""
35120 FOR SI% = 1 TO LEN(S$)
35130 SC$ = MID$(S$, SI%, 1)
35140 IF SC$ = "&" THEN SC$ = "&amp;"
35150 IF SC$ = "<" THEN SC$ = "&lt;"
35160 IF SC$ = ">" THEN SC$ = "&gt;"
35170 IF SC$ = CHR$(34) THEN SC$ = "&quot;"
35180 IF SC$ = "'" THEN SC$ = "&#039;"
35190 R$ = R$ + SC$
35195 NEXT SI%: RETURN
35200 REM ---- json_encode(S$) -> R$, quotes included
35210 R$ = Q$
35220 FOR SI% = 1 TO LEN(S$)
35230 SC$ = MID$(S$, SI%, 1)
35240 IF SC$ = "\" OR SC$ = Q$ THEN SC$ = "\" + SC$
35250 IF ASC(SC$) < 32 THEN SC$ = "\u00" + RIGHT$("0" + HEX$(ASC(SC$)), 2)
35260 R$ = R$ + SC$
35270 NEXT SI%: R$ = R$ + Q$: RETURN
35400 REM ---- is_numeric(S$) -> ISNUM%. Digits only, nine at most.
35410 ISNUM% = 0: IF S$ = "" OR LEN(S$) > 9 THEN RETURN
35420 FOR SI% = 1 TO LEN(S$): IF MID$(S$, SI%, 1) < "0" OR MID$(S$, SI%, 1) > "9" THEN RETURN
35430 NEXT SI%: ISNUM% = -1: RETURN
35500 REM ---- hash(S$) -> R$. Not cryptography. Arithmetic with confidence.
35510 R$ = ""
35520 FOR SR% = 1 TO 4: H# = 5381 + SR% * 7919
35530 FOR SI% = 1 TO LEN(S$): H# = H# * 33 + ASC(MID$(S$, SI%, 1)) + SR%: H# = H# - INT(H# / 16777213#) * 16777213#: NEXT SI%
35540 R$ = R$ + RIGHT$("000000" + LCASE$(HEX$(H#)), 6)
35550 NEXT SR%: RETURN
