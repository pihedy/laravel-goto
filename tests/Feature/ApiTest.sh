# tests/Feature/ApiTest.sh

it "rejects the api without a token with 401"
    get /api/users
    assert_status 401
    assert_header "Content-Type: application/json"
    assert_see '"message":"Unauthenticated."'
    assert_see "?ILLEGAL DIRECT ERROR IN 14050"

it "rejects the api with a wrong token"
    get /api/users "Bearer 20-GOTO-10"
    assert_status 401

it "lists users as json with a valid token"
    get /api/users "Bearer $(dotenv API_TOKEN)"
    assert_status 200
    assert_header "Content-Type: application/json"
    assert_see '{"id":1,"name":"John G. Kemeny","email":"kemeny@example.com"'

it "shows one user as json"
    get /api/users/2 "Bearer $(dotenv API_TOKEN)"
    assert_status 200
    assert_see '"name":"Thomas E. Kurtz"'

it "returns json 404 for a missing user"
    get /api/users/999 "Bearer $(dotenv API_TOKEN)"
    assert_status 404
    assert_see "?OUT OF DATA ERROR IN 3140"
