1000 REM ===== app/Http/Controllers/WelcomeController.bas ===== LINES 1000-1999
1010 REM ---- index()  GET /
1020 EKEY$ = "APP_NAME": GOSUB 36500
1030 VK$ = "APP_NAME$": VV$ = EVAL$: GOSUB 33800
1040 VNAME$ = "welcome": GOSUB 33000: RBODY$ = RENDER$: RETURN
