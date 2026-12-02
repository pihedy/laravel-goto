14000 REM ===== app/Http/Middleware/Authenticate.bas ===== LINES 14000-14999
14010 REM Bearer tokens. The token is API_TOKEN in .env. Sanctum, if you squint.
14020 IF PHASE$ = "AFTER" THEN RETURN
14030 EKEY$ = "API_TOKEN": GOSUB 36500: TOK$ = EVAL$
14040 IF TOK$ <> "" AND ENVIRON$("HTTP_AUTHORIZATION") = "Bearer " + TOK$ THEN RETURN
14050 STATUS% = 401: ERRMSG$ = "ILLEGAL DIRECT ERROR": ERRDETAIL$ = "Unauthenticated.": GOSUB 34000: RETURN
