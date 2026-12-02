9000 REM ===== app/Http/Kernel.bas ===== LINES 9000-9999
9010 REM The HTTP kernel. Middleware are GOSUB targets, groups are DATA.
9100 REM ---- Middleware aliases. Position N is dispatched to target N below.
9110 DATA "headers", "csrf", "auth", "*"
9200 REM ---- Groups. "global" runs on every routed request.
9210 DATA "global", "headers"
9220 DATA "web", "csrf"
9230 DATA "api", ""
9290 DATA "*", ""
9500 REM ---- The middleware dispatcher.
9510 ON MW% GOSUB 12000, 13000, 14000: RETURN
