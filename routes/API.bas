11000 REM ===== routes/API.bas ===== LINES 11000-11999
11010 REM API routes. Prefixed with /api and guarded by a Bearer token.
11100 REM     METHOD  URI            MIDDLEWARE   ACTION
11110 DATA    "GET",  "/users",      "api,auth",  "ApiUserController@index"
11120 DATA    "GET",  "/users/{id}", "api,auth",  "ApiUserController@show"
11190 DATA    "*",    "",            "",          ""
11900 ON ROUTE% GOSUB 3000, 3100: RETURN
