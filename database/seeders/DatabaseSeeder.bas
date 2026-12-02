60000 REM ===== database/seeders/DatabaseSeeder.bas ===== LINES 60000-60999
60010 PRINT: PRINT "   INFO  Seeding database.": PRINT
60020 RESTORE 60110
60030 READ UNEW$, UNEWEMAIL$, UCREATEDAT$: IF UNEW$ = "*" THEN PRINT: RETURN
60040 GOSUB 20300: PRINT "  User #"; LTRIM$(STR$(UNEWID&)); " "; UNEW$; " "; STRING$(48 - LEN(UNEW$), "."); " DONE"
60050 GOTO 60030
60100 REM The men who started it, on the morning it started.
60110 DATA "John G. Kemeny",  "kemeny@example.com", "1964-05-01 04:00:00"
60120 DATA "Thomas E. Kurtz", "kurtz@example.com",  "1964-05-01 04:00:00"
60190 DATA "*", "", ""
