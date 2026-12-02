# tests/TestCase.sh - a tiny Pest, in uppercase.
#
# Requests run straight through build/app with a CGI environment,
# so the tests need no web server.

PASSED=0
FAILED=0
T0=$(date +%s%N)
RESPONSE_STATUS=""
RESPONSE_HEADERS=""
RESPONSE_BODY=""
CURRENT_TEST=""
CURRENT_OK=1
FILE_OK=1
FILE_OUT=""

_request() {  # _request METHOD URI [BODY] [AUTHORIZATION] [APP_DIR]
    local method="$1" uri="$2" body="${3:-}" auth="${4:-}" dir="${5:-.}" raw
    raw="$(cd "$dir" && printf '%s' "$body" | \
        REQUEST_METHOD="$method" REQUEST_URI="$uri" \
        CONTENT_LENGTH="${#body}" CONTENT_TYPE="application/x-www-form-urlencoded" \
        HTTP_AUTHORIZATION="$auth" DB_DATABASE="$TEST_DB" \
        ./build/app)"
    RESPONSE_HEADERS="$(printf '%s\n' "$raw" | sed '/^$/q')"
    RESPONSE_BODY="$(printf '%s\n' "$raw" | sed '1,/^$/d')"
    RESPONSE_STATUS="$(printf '%s\n' "$RESPONSE_HEADERS" | sed -n 's/^Status: \([0-9]*\).*/\1/p')"
}

TEST_DB="$(pwd)/storage/framework/testing"

get()      { _request GET "$1" "" "${2:-}"; }
post()     { _request POST "$1" "$2"; }
csrf_token() {
    get /users
    printf '%s' "$RESPONSE_BODY" | sed -n 's/.*name="_token" value="\([0-9a-f]*\)".*/\1/p' | head -1
}

# Console tests run against a copy of the app, so they can break it.
sandbox() {
    SANDBOX="$(mktemp -d)"
    cp -r basictisan bootstrap app framework routes database resources stubs "$SANDBOX"/
    mkdir -p "$SANDBOX/storage/logs"
}
in_sandbox() {  # in_sandbox ARGS... -> OUTPUT, EXIT_CODE
    OUTPUT="$(cd "$SANDBOX" && bash ./basictisan "$@" 2>&1)"
    EXIT_CODE=$?
}

it() {
    _finish_test
    CURRENT_TEST="$1"
    CURRENT_OK=1
    CURRENT_FAILS=""
    T1=$(date +%s%N)
}

_fail() {
    CURRENT_OK=0
    CURRENT_FAILS="${CURRENT_FAILS}      ${R}$1${N}"$'\n'
}

_finish_test() {
    [ -z "$CURRENT_TEST" ] && return 0
    local name ms=$(( ($(date +%s%N) - T1) / 1000000 ))
    name="$(printf '%s' "$CURRENT_TEST" | tr a-z A-Z)"
    if [ $CURRENT_OK -eq 1 ]; then
        PASSED=$((PASSED + 1))
        FILE_OUT="${FILE_OUT}  ${G}✓${N} ${name} ${D}${ms}ms${N}"$'\n'
    else
        FAILED=$((FAILED + 1)); FILE_OK=0
        FILE_OUT="${FILE_OUT}  ${R}⨯ ${name}${N}"$'\n'"${CURRENT_FAILS}"
    fi
    CURRENT_TEST=""
}

test_file() {
    local f="$1" class
    class="Tests\\Feature\\$(basename "$f" .sh)"
    FILE_OK=1; FILE_OUT=""
    source "$f"
    _finish_test
    echo
    if [ $FILE_OK -eq 1 ]; then
        printf "   ${B}\033[30;42m PASS ${N} %s\n" "$class"
    else
        printf "   ${B}\033[37;41m FAIL ${N} %s\n" "$class"
    fi
    printf '%s' "$FILE_OUT"
}

assert_status() {
    [ "$RESPONSE_STATUS" = "$1" ] || _fail "Expected status $1, got ${RESPONSE_STATUS:-nothing}."
}
assert_see() {
    printf '%s' "$RESPONSE_BODY" | grep -qF -- "$1" || _fail "Expected to see [$1]."
}
assert_dont_see() {
    if printf '%s' "$RESPONSE_BODY" | grep -qF -- "$1"; then _fail "Did not expect to see [$1]."; fi
}
assert_header() {
    printf '%s' "$RESPONSE_HEADERS" | grep -qF -- "$1" || _fail "Expected header [$1]."
}
assert_output() {
    printf '%s' "$OUTPUT" | grep -qF -- "$1" || _fail "Expected output [$1], got: $(printf '%s' "$OUTPUT" | tr '\n' ' ' | cut -c1-200)"
}
assert_exit() {
    [ "$EXIT_CODE" = "$1" ] || _fail "Expected exit code $1, got $EXIT_CODE."
}

test_summary() {
    _finish_test
    local ms=$(( ($(date +%s%N) - T0) / 1000000 ))
    echo
    if [ $FAILED -gt 0 ]; then
        printf "  ${D}Tests:${N}    ${R}%d failed${N}, ${G}%d passed${N}\n" "$FAILED" "$PASSED"
    else
        printf "  ${D}Tests:${N}    ${G}%d passed${N}\n" "$PASSED"
    fi
    printf "  ${D}Duration:${N} %sms\n\n" "$ms"
    [ $FAILED -eq 0 ] && printf "  ${B}READY.${N}\n\n"
    [ $FAILED -eq 0 ]
}
