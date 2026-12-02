12000 REM ===== app/Http/Middleware/AddRetroHeaders.bas ===== LINES 12000-12999
12010 REM Runs on every routed request, and does its work on the way out.
12020 IF PHASE$ = "BEFORE" THEN RETURN
12030 HDR$ = "X-Powered-By: BASIC": GOSUB 31100
12040 HDR$ = "X-Goto: considered helpful": GOSUB 31100: RETURN
