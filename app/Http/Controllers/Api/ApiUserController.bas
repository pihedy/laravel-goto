3000 REM ===== app/Http/Controllers/Api/ApiUserController.bas ===== LINES 3000-3999
3010 REM ---- index()  GET /api/users
3020 GOSUB 20100: J$ = ""
3030 FOR CI% = 1 TO UCOUNT%
3040 IF CI% > 1 THEN J$ = J$ + ","
3050 JID& = UID&(CI%): JNAME$ = UNAME$(CI%): JEMAIL$ = UEMAIL$(CI%): JAT$ = UCREATED$(CI%): GOSUB 3900
3060 J$ = J$ + R$
3070 NEXT CI%
3080 RBODY$ = "{" + Q$ + "data" + Q$ + ":[" + J$ + "]}": GOSUB 31300: RETURN
3100 REM ---- show($id)  GET /api/users/{id}
3110 S$ = PARAM$: GOSUB 35400
3120 IF ISNUM% = 0 THEN STATUS% = 500: ERRMSG$ = "ILLEGAL QUANTITY ERROR": ERRDETAIL$ = "The id must be a number.": GOSUB 34000: RETURN
3130 UFIND& = VAL(PARAM$): GOSUB 20200
3140 IF FOUND% = 0 THEN STATUS% = 404: ERRMSG$ = "OUT OF DATA ERROR": ERRDETAIL$ = "No query results for model [User] " + PARAM$ + ".": GOSUB 34000: RETURN
3150 JID& = USERID&: JNAME$ = USERNAME$: JEMAIL$ = USEREMAIL$: JAT$ = USERCREATED$: GOSUB 3900
3160 RBODY$ = "{" + Q$ + "data" + Q$ + ":" + R$ + "}": GOSUB 31300: RETURN
3900 REM ---- UserResource: JID&, JNAME$, JEMAIL$, JAT$ -> R$
3910 JO$ = "{" + Q$ + "id" + Q$ + ":" + LTRIM$(STR$(JID&))
3920 S$ = JNAME$: GOSUB 35200: JO$ = JO$ + "," + Q$ + "name" + Q$ + ":" + R$
3930 S$ = JEMAIL$: GOSUB 35200: JO$ = JO$ + "," + Q$ + "email" + Q$ + ":" + R$
3940 S$ = JAT$: GOSUB 35200: R$ = JO$ + "," + Q$ + "created_at" + Q$ + ":" + R$ + "}": RETURN
