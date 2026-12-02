33000 REM ===== framework/View/Blade.bas ===== LINES 33000-33999
33010 REM view(VNAME$) -> RENDER$. Templates live in resources/views/*.blade.html
33020 RENDER$ = "": LAYOUT$ = "": NSEC% = 0: CURSEC% = 0
33030 BFILE$ = VNAME$: BMODE% = 1: GOSUB 33100
33040 IF LAYOUT$ = "" THEN RETURN
33050 BFILE$ = LAYOUT$: BMODE% = 2: CURSEC% = 0: GOSUB 33100: RETURN
33100 REM ---- compile one template file. BMODE% 1 = the view, 2 = its layout
33110 BP$ = "resources/views/"
33120 FOR BI% = 1 TO LEN(BFILE$)
33130 BC$ = MID$(BFILE$, BI%, 1): IF BC$ = "." THEN BC$ = "/"
33140 BP$ = BP$ + BC$
33150 NEXT BI%
33160 BF% = FREEFILE: OPEN BP$ + ".blade.html" FOR INPUT AS #BF%
33170 IF EOF(BF%) THEN CLOSE #BF%: RETURN
33180 LINE INPUT #BF%, BL$: BT$ = LTRIM$(RTRIM$(BL$))
33190 IF LEFT$(BT$, 10) = "@extends('" THEN LAYOUT$ = MID$(BT$, 11, LEN(BT$) - 12): GOTO 33170
33200 IF LEFT$(BT$, 9) = "@section(" THEN GOSUB 33400: GOTO 33170
33210 IF BT$ = "@endsection" THEN CURSEC% = 0: GOTO 33170
33220 GOSUB 33300
33230 IF CURSEC% > 0 THEN SECV$(CURSEC%) = SECV$(CURSEC%) + BO$ + LF$: GOTO 33170
33240 IF BMODE% = 1 AND LAYOUT$ <> "" THEN 33170
33250 RENDER$ = RENDER$ + BO$ + LF$: GOTO 33170
33300 REM ---- interpolate BL$ -> BO$: {{ }}, {!! !!}, @csrf, @yield
33305 BO$ = "": BI% = 1
33310 BA% = INSTR(BI%, BL$, "{"): BB% = INSTR(BI%, BL$, "@")
33315 IF BA% = 0 AND BB% = 0 THEN BO$ = BO$ + MID$(BL$, BI%): RETURN
33320 IF BA% = 0 OR (BB% > 0 AND BB% < BA%) THEN BA% = BB%
33325 BO$ = BO$ + MID$(BL$, BI%, BA% - BI%): BI% = BA%
33330 IF MID$(BL$, BI%, 3) = "{!!" THEN 33350
33335 IF MID$(BL$, BI%, 2) = "{{" THEN 33370
33340 IF MID$(BL$, BI%, 5) = "@csrf" THEN BO$ = BO$ + "<input type=" + Q$ + "hidden" + Q$ + " name=" + Q$ + "_token" + Q$ + " value=" + Q$ + CSRF$ + Q$ + ">": BI% = BI% + 5: GOTO 33310
33342 IF MID$(BL$, BI%, 8) = "@yield('" THEN 33390
33345 BO$ = BO$ + MID$(BL$, BI%, 1): BI% = BI% + 1: GOTO 33310
33350 BE% = INSTR(BI% + 3, BL$, "!!}"): IF BE% = 0 THEN 33345
33355 VK$ = LTRIM$(RTRIM$(MID$(BL$, BI% + 3, BE% - BI% - 3))): GOSUB 33900
33360 BO$ = BO$ + VV$: BI% = BE% + 3: GOTO 33310
33370 BE% = INSTR(BI% + 2, BL$, "}}"): IF BE% = 0 THEN 33345
33375 VK$ = LTRIM$(RTRIM$(MID$(BL$, BI% + 2, BE% - BI% - 2))): GOSUB 33900
33380 S$ = VV$: GOSUB 35100: BO$ = BO$ + R$: BI% = BE% + 2: GOTO 33310
33390 BE% = INSTR(BI% + 8, BL$, "')"): IF BE% = 0 THEN 33345
33392 SK$ = MID$(BL$, BI% + 8, BE% - BI% - 8): GOSUB 33500
33394 BO$ = BO$ + SV$: BI% = BE% + 2: GOTO 33310
33400 REM ---- @section('name') ... @endsection, or @section('name', 'value')
33410 SA% = INSTR(BT$, "'"): SB% = INSTR(SA% + 1, BT$, "'"): SK$ = MID$(BT$, SA% + 1, SB% - SA% - 1)
33420 GOSUB 33600: SC% = INSTR(SB% + 1, BT$, "'")
33430 IF SC% = 0 THEN CURSEC% = SI%: SECV$(SI%) = "": RETURN
33440 SD% = INSTR(SC% + 1, BT$, "'"): SECV$(SI%) = MID$(BT$, SC% + 1, SD% - SC% - 1): RETURN
33500 REM ---- @yield(SK$) -> SV$
33510 SV$ = "": FOR SJ% = 1 TO NSEC%: IF SECN$(SJ%) = SK$ THEN SV$ = SECV$(SJ%)
33520 NEXT SJ%
33530 IF RIGHT$(SV$, 1) = LF$ THEN SV$ = LEFT$(SV$, LEN(SV$) - 1)
33540 RETURN
33600 REM ---- find or create section SK$ -> SI%
33610 FOR SI% = 1 TO NSEC%: IF SECN$(SI%) = SK$ THEN RETURN
33620 NEXT SI%
33630 NSEC% = NSEC% + 1: SI% = NSEC%: SECN$(SI%) = SK$: SECV$(SI%) = "": RETURN
33800 REM ---- view()->with(VK$, VV$)
33810 FOR VI% = 1 TO NV%: IF VDK$(VI%) = VK$ THEN VDV$(VI%) = VV$: RETURN
33820 NEXT VI%
33830 NV% = NV% + 1: VDK$(NV%) = VK$: VDV$(NV%) = VV$: RETURN
33900 REM ---- VK$ -> VV$. Undefined variables are empty strings, as Kemeny and Kurtz intended.
33910 VV$ = "": FOR VI% = 1 TO NV%: IF VDK$(VI%) = VK$ THEN VV$ = VDV$(VI%): RETURN
33920 NEXT VI%: RETURN
