10000 REM ===== routes/WEB.bas ===== LINES 10000-10999
10010 REM Each DATA row is a route. The Nth row is dispatched to the Nth
10020 REM target of ON ROUTE% GOSUB below. Keep them in the same order.
10030 REM This is called convention over configuration.
10100 REM     METHOD  URI            MIDDLEWARE  ACTION
10110 DATA    "GET",  "/",           "web",      "WelcomeController@index"
10120 DATA    "GET",  "/users",      "web",      "UserController@index"
10130 DATA    "GET",  "/users/{id}", "web",      "UserController@show"
10140 DATA    "POST", "/users",      "web",      "UserController@store"
10190 DATA    "*",    "",            "",         ""
10900 ON ROUTE% GOSUB 1000, 2000, 2100, 2200: RETURN
