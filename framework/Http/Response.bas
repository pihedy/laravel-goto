31000 REM ===== framework/Http/Response.bas ===== LINES 31000-31999
31010 STATUS% = 200: CTYPE$ = "text/html; charset=utf-8": HDRS$ = "": RBODY$ = ""
31020 TRACE$ = "": ABORTED% = 0: RETURN
31100 REM ---- header(HDR$)
31110 HDRS$ = HDRS$ + HDR$ + LF$: RETURN
31200 REM ---- redirect(LOCATION$)
31210 STATUS% = 302: HDR$ = "Location: " + LOCATION$: GOSUB 31100: RBODY$ = "": RETURN
31300 REM ---- response()->json(RBODY$)
31310 CTYPE$ = "application/json": RETURN
31400 REM ---- STATUS% -> REASON$
31410 REASON$ = "Internal Server Error"
31420 IF STATUS% = 200 THEN REASON$ = "OK"
31430 IF STATUS% = 302 THEN REASON$ = "Found"
31440 IF STATUS% = 401 THEN REASON$ = "Unauthorized"
31450 IF STATUS% = 404 THEN REASON$ = "Not Found"
31460 IF STATUS% = 413 THEN REASON$ = "Content Too Large"
31470 IF STATUS% = 419 THEN REASON$ = "Page Expired"
31480 IF STATUS% = 422 THEN REASON$ = "Unprocessable Content"
31490 RETURN
31800 REM ---- write one line to storage/logs/basic.log. Failing to log is not an error.
31810 NOLOG% = 0: ON ERROR GOTO 31890
31820 D$ = DATE$: LGF% = FREEFILE: OPEN "storage/logs/basic.log" FOR APPEND AS #LGF%
31825 IF NOLOG% THEN 31880
31830 PRINT #LGF%, "["; MID$(D$, 7, 4); "-"; LEFT$(D$, 2); "-"; MID$(D$, 4, 2); " "; TIME$; "] "; METHOD$; " "; URI$; STATUS%; ERRTEXT$
31840 CLOSE #LGF%
31880 ON ERROR GOTO 34500: RETURN
31890 NOLOG% = -1: RESUME NEXT
31900 REM ---- send(): a Status line, the headers, an empty line, the body
31910 GOSUB 31400
31920 PRINT "Status: " + LTRIM$(STR$(STATUS%)) + " " + REASON$
31930 PRINT "Content-Type: " + CTYPE$
31940 IF TRACE$ <> "" THEN PRINT "X-Gosub-Trace: " + TRACE$
31950 PRINT HDRS$;
31960 PRINT
31970 PRINT RBODY$;
31980 GOSUB 31800: RETURN
