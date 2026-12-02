# tests/Feature/WebTest.sh

it "renders the welcome page"
    get /
    assert_status 200
    assert_see "Laravel for BASIC"
    assert_see "READY."

it "adds the retro headers on the way out"
    get /
    assert_header "X-Powered-By: BASIC"

it "runs the after phase of middleware in reverse order"
    get /users
    assert_header "X-Gosub-Trace: headers:BEFORE, csrf:BEFORE, UserController@index, csrf:AFTER, headers:AFTER"

it "lists the seeded users"
    get /users
    assert_status 200
    assert_see "John G. Kemeny"
    assert_see "Thomas E. Kurtz"

it "shows a user by id"
    get /users/1
    assert_status 200
    assert_see "kemeny@example.com"
    assert_see "1964-05-01"

it "returns 404 with undef'd statement for an unknown route"
    get /this/does/not/exist
    assert_status 404
    assert_see "?UNDEF&#039;D STATEMENT ERROR IN 10900"

it "returns 404 with out of data for a missing user"
    get /users/999
    assert_status 404
    assert_see "?OUT OF DATA ERROR IN 2140"

it "returns 500 with illegal quantity for a non-numeric id"
    get /users/abc
    assert_status 500
    assert_see "?ILLEGAL QUANTITY ERROR IN 2120"

it "rejects a post without a csrf token with 419"
    post /users "name=Ada&email=ada%40example.com"
    assert_status 419
    assert_see "?TOKEN MISMATCH ERROR IN 13050"

it "asks you to redo from start when validation fails"
    post /users "_token=$(csrf_token)&name=&email=nope"
    assert_status 422
    assert_see "?REDO FROM START IN 2270"
    assert_see "The name field is required."

it "stores a user and redirects"
    post /users "_token=$(csrf_token)&name=Ada+Lovelace&email=ada%40example.com"
    assert_status 302
    assert_header "Location: /users/3"
    get /users/3
    assert_see "Ada Lovelace"
    assert_see "ada@example.com"

it "escapes output in {{ }}"
    post /users "_token=$(csrf_token)&name=%3Cscript%3Ealert(1)%3C%2Fscript%3E&email=x%40example.com"
    get /users/4
    assert_see "&lt;script&gt;alert(1)&lt;/script&gt;"
    assert_dont_see "<script>"
