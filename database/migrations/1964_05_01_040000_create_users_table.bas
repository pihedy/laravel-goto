50000 REM ===== database/migrations/1964_05_01_040000_create_users_table.bas ===== LINES 50000-50999
50010 MIGRATION$ = "1964_05_01_040000_create_users_table": GOSUB 38100: IF RAN% THEN 50090
50020 REM ---- up(): a table is a file, a row is a line, Schema::create is OPEN FOR OUTPUT.
50030 MF% = FREEFILE: OPEN DBPATH$ + "/users.dat" FOR OUTPUT AS #MF%: CLOSE #MF%
50040 GOSUB 38200
50090 REM Falls through to the next migration.
