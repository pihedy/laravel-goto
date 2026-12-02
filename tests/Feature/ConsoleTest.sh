# tests/Feature/ConsoleTest.sh - the compiler, on a copy of the app

it "refuses to build two files with the same line number"
    sandbox
    printf '4000 REM ===== PostController ===== LINES 4000-4999\n2050 PRINT "MINE NOW"\n' \
        > "$SANDBOX/app/Http/Controllers/PostController.bas"
    in_sandbox build
    assert_exit 1
    assert_output "?DUPLICATE LINE 2050 IN UserController AND PostController"

it "lints a line without a number"
    sandbox
    printf '4000 REM ===== BrokenController ===== LINES 4000-4999\nPRINT "OOPS"\n' \
        > "$SANDBOX/app/Http/Controllers/BrokenController.bas"
    in_sandbox lint
    assert_exit 1
    assert_output "?SYNTAX ERROR IN app/Http/Controllers/BrokenController.bas:2 (line has no number)"

it "allocates the next free line range for make:controller"
    sandbox
    in_sandbox make:controller Post
    assert_output "Lines 4000-4999 reserved"
    in_sandbox make:controller Comment
    assert_output "Lines 5000-5999 reserved"
    in_sandbox lint
    assert_exit 0

it "renumbers by tens and the program still runs"
    sandbox
    in_sandbox renum
    assert_exit 0
    assert_output "REFERENCES UPDATED"
    grep -q "^2120 REM ---- show" "$SANDBOX/app/Http/Controllers/UserController.bas" || _fail "show() did not move to 2120."
    grep -q "GOSUB 1000, 2000, 2120, 2220" "$SANDBOX/routes/WEB.bas" || _fail "The route table still points at the old lines."
    in_sandbox build
    assert_exit 0
    _request GET /users/2 "" "" "$SANDBOX"
    assert_status 200
    assert_see "Thomas E. Kurtz"
    _request GET /users/999 "" "" "$SANDBOX"
    assert_status 404
    assert_see "?OUT OF DATA ERROR IN 2160"
    rm -rf "$SANDBOX"
