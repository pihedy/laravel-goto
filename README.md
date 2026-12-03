<div align="center">

```
 ██╗      █████╗ ██████╗  █████╗ ██╗   ██╗███████╗██╗
 ██║     ██╔══██╗██╔══██╗██╔══██╗██║   ██║██╔════╝██║
 ██║     ███████║██████╔╝███████║██║   ██║█████╗  ██║
 ██║     ██╔══██║██╔══██╗██╔══██║╚██╗ ██╔╝██╔══╝  ██║
 ███████╗██║  ██║██║  ██║██║  ██║ ╚████╔╝ ███████╗███████╗
 ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝  ╚═══╝  ╚══════╝╚══════╝
            ─────────  f o r   B A S I C  ─────────
                          READY.
```

### The BASIC framework for ambitious applications.

<p>
<img src="https://img.shields.io/badge/BASIC-since%201964-0a3d91?style=flat-square" alt="BASIC since 1964">
<img src="https://img.shields.io/badge/GOTO-considered%20helpful-success?style=flat-square" alt="GOTO considered helpful">
<img src="https://img.shields.io/badge/namespaces-line%20numbers-orange?style=flat-square" alt="Namespaces: line numbers">
<img src="https://img.shields.io/badge/AI--first-yes-ff2d20?style=flat-square" alt="AI-first">
<img src="https://img.shields.io/badge/understanding-optional-lightgrey?style=flat-square" alt="Understanding: optional">
<img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="License: MIT">
</p>

**Ship confidently. Understand optionally.**

[About](#about-laravel-for-basic) ·
[Why BASIC?](#why-basic) ·
[A Taste](#a-taste-of-laravel-for-basic) ·
[Getting Started](#getting-started) ·
[How it works](#how-it-works) ·
[Performance](#performance) ·
[Roadmap](#roadmap) ·
[Contributing](#contributing)

</div>

| | ms / request | Requests / sec | Size |
| --- | ---: | ---: | ---: |
| **Laravel for BASIC** | **1.24** | **807** | **170 KB** |
| Rust | 1.31 | 791 | 347 KB |
| Go | 1.70 | 589 | 1.4 MB |
| PHP 8.3 | 17.01 | 59 | 20 MB |

**Faster than Go. Smaller than Rust. 14× faster than PHP. Since 1964.**<br>
<sub>Measured with `./basictisan bench`. Terms and conditions apply: see [Performance](#performance).</sub>

🧩 **Part of the movement:** Laravel GOTO is proudly listed in<br>
**[Laravel for Laravel Ports](https://github.com/pihedy/laravel-for-laravel-ports)**, the collection of Laravel ports nobody asked for.<br>
<sub>Rust, Go, COBOL, BASIC… and now emoji. Go see the others. 😁</sub>

---

> [!IMPORTANT]
> **Laravel for BASIC is an unofficial, satirical project.** It is not affiliated with, endorsed by, or connected to Laravel or Laravel Holdings Inc. "Laravel" is used here purely for parody and commentary.

---

## About Laravel for BASIC

Software development is changing. As AI agents become increasingly capable of writing and maintaining application code, the programming language itself is becoming less relevant.

Naturally, we asked ourselves: **why stop at COBOL?**

Laravel for BASIC is a modern, **AI-first, full-stack web framework** for the language that taught a generation to program, one `10 PRINT "HELLO"` at a time. Routes, controllers, models, middleware, Blade views, migrations, seeders, a CLI and feature tests: everything you expect, compiled into **one single program**, sorted by line number.

> GOTO considered helpful.

## Why BASIC?

Other frameworks need namespaces, autoloaders and dependency injection containers. BASIC solved all of that in 1964 with a single idea: **every line has a number**.

|                          | PHP             | BASIC                                  |
| ------------------------ | --------------- | -------------------------------------- |
| First released           | 1995            | **1964**                               |
| Line numbers             | Not needed      | **Mandatory, and they are the namespace** |
| `GOTO`                   | Frowned upon    | **Considered helpful**                 |
| Modules                  | Many            | **One. The program.**                  |
| Variable scope           | Local, mostly   | **Global. All of it.**                 |
| Name collisions          | `use` statements | **`?DUPLICATE LINE 2050`**            |
| Context for your AI agent| Limited         | **Every line, every time**             |

## Everything you love about Laravel

- 🛣️ **Expressive routing**: a `DATA` table and an `ON ROUTE% GOSUB`
- 🎮 **Controllers**: `GOSUB` targets that end in `RETURN`
- 🧅 **Middleware**: a `GOSUB` chain with a `BEFORE` and an `AFTER` phase, unwound in reverse
- 🗄️ **Eloquent, if you squint**: one sequential file per table, `WRITE #` in, `INPUT #` out
- 🗃️ **Migrations** that run by falling through from one file to the next
- 🌱 **Seeders** made of `READ` and `DATA`, as nature intended
- 🧩 **Blade**: `@extends`, `@section`, `@yield`, `{{ }}`, `{!! !!}` and `@csrf`
- 🔐 **API authentication** with Bearer tokens
- 🛠️ **basictisan**: `build`, `renum`, `lint`, `make:controller`, `route:list`, `test`...
- 🧪 **Feature tests**, Pest-style, in uppercase

## A taste of Laravel for BASIC

All snippets below are taken from this repository, unedited.

### Routing

Each `DATA` row is a route. The Nth row goes to the Nth target of `ON ROUTE% GOSUB`. Keep them in the same order. This is called convention over configuration.

```basic
10100 REM     METHOD  URI            MIDDLEWARE  ACTION
10110 DATA    "GET",  "/",           "web",      "WelcomeController@index"
10120 DATA    "GET",  "/users",      "web",      "UserController@index"
10130 DATA    "GET",  "/users/{id}", "web",      "UserController@show"
10140 DATA    "POST", "/users",      "web",      "UserController@store"
10190 DATA    "*",    "",            "",         ""
10900 ON ROUTE% GOSUB 1000, 2000, 2100, 2200: RETURN
```

### Controllers

Every controller owns a line range. `WelcomeController` is 1000–1999, `UserController` is 2000–2999. Arguments are global variables. So are return values. So is everything.

```basic
2100 REM ---- show($id)  GET /users/{id}
2110 S$ = PARAM$: GOSUB 35400
2120 IF ISNUM% = 0 THEN STATUS% = 500: ERRMSG$ = "ILLEGAL QUANTITY ERROR": ERRDETAIL$ = "[" + PARAM$ + "] is not a number.": GOSUB 34000: RETURN
2130 UFIND& = VAL(PARAM$): GOSUB 20200
2140 IF FOUND% = 0 THEN STATUS% = 404: ERRMSG$ = "OUT OF DATA ERROR": ERRDETAIL$ = "No query results for model [User] " + PARAM$ + ".": GOSUB 34000: RETURN
```

> [!TIP]
> `GOSUB 20200` is `User::find()`. `GOSUB 34000` is `abort()`. `GOSUB 33000` is `view()`. You'll remember them. Or your agent will.

### Middleware

Middleware are `GOSUB` targets, groups are `DATA`. Every middleware runs `BEFORE` the controller and again `AFTER` it, in reverse order:

```basic
9110 DATA "headers", "csrf", "auth", "*"
9210 DATA "global", "headers"
9220 DATA "web", "csrf"
9510 ON MW% GOSUB 12000, 13000, 14000: RETURN
```

```basic
12020 IF PHASE$ = "BEFORE" THEN RETURN
12030 HDR$ = "X-Powered-By: BASIC": GOSUB 31100
```

Don't believe the onion? Every response says how it was peeled:

```
X-Gosub-Trace: headers:BEFORE, csrf:BEFORE, UserController@index, csrf:AFTER, headers:AFTER
```

### Seeders

```basic
60020 RESTORE 60110
60030 READ UNEW$, UNEWEMAIL$, UCREATEDAT$: IF UNEW$ = "*" THEN PRINT: RETURN
60040 GOSUB 20300: PRINT "  User #"; LTRIM$(STR$(UNEWID&)); " "; UNEW$; " "; STRING$(48 - LEN(UNEW$), "."); " DONE"
60050 GOTO 60030
60110 DATA "John G. Kemeny",  "kemeny@example.com", "1964-05-01 04:00:00"
60120 DATA "Thomas E. Kurtz", "kurtz@example.com",  "1964-05-01 04:00:00"
```

### Blade

Template variables keep their sigils:

```html
<tr><td>{{ ID$ }}</td><td><a href="/users/{{ ID$ }}">{{ NAME$ }}</a></td><td>{{ EMAIL$ }}</td></tr>
```

`{{ }}` escapes, `{!! !!}` doesn't, `@csrf` does what you think. Undefined variables are empty strings, as Kemeny and Kurtz intended.

### Errors

`abort()` speaks fluent BASIC, and always tells you the line:

| You did                        | HTTP | You get                         |
| ------------------------------ | ---- | ------------------------------- |
| `GET /nope`                    | 404  | `?UNDEF'D STATEMENT ERROR IN 10900` |
| `GET /users/999`               | 404  | `?OUT OF DATA ERROR IN 2140`    |
| `GET /users/abc`               | 500  | `?ILLEGAL QUANTITY ERROR IN 2120` |
| Failed validation              | 422  | `?REDO FROM START IN 2270`      |
| Forgot `@csrf`                 | 419  | `?TOKEN MISMATCH ERROR IN 13050` |
| No Bearer token on `/api`      | 401  | `?ILLEGAL DIRECT ERROR IN 14050` |
| Forgot to migrate              | 500  | `?FILE NOT FOUND ERROR IN 20110` |

The last one isn't hand-written: real runtime errors are caught by `ON ERROR GOTO` and get the same treatment.

### Basictisan

```bash
./basictisan build                    # sort every file into one program, compile it
./basictisan make:controller Post     # Lines 4000-4999 reserved.
./basictisan renum                    # renumber by tens, fix every GOTO
./basictisan lint                     # every line numbered, in range, in order
./basictisan list 2000-2999           # LIST, the original code viewer
./basictisan route:list
./basictisan migrate:fresh --seed
./basictisan test
./basictisan bench                    # vs PHP, Go and Rust
./basictisan inspire
./basictisan about
```

Two files claiming the same line is the namespace collision in its original form, and the build will not have it:

```
?DUPLICATE LINE 2050 IN UserController AND PostController
```

## Getting started

### Requirements

| Component            | Supported                                                 |
| -------------------- | --------------------------------------------------------- |
| Runtime              | Docker. The image brings FreeBASIC 1.10 and lighttpd      |
| Dialect              | QBasic-compatible (`fbc -lang qb`)                        |
| Database             | Sequential files. One per table, one line per row         |
| Operating system     | Linux, macOS, Windows (Git Bash or WSL)                   |
| Monitor              | Green phosphor recommended                                |

### Installation

You need Docker (with Docker Compose) and Git. You don't need a BASIC compiler: the image includes one.

1. Clone the repository:

   ```bash
   git clone https://github.com/<your-org>/laravel-goto.git my-app
   cd my-app
   ```

2. Optional: if port 8000 is already taken, create `.env` and pick another port:

   ```bash
   cp .env.example .env
   # then edit: APP_PORT=8071
   ```

3. Start the server:

   ```bash
   ./basictisan serve
   ```

   On first start, the container creates `.env` if it doesn't exist, generates `APP_KEY`, builds the program, migrates and seeds.

4. Open `http://localhost:8000` (or the port you set). Try `/users`, and `/api/users` with `Authorization: Bearer 10-PRINT-READY` (the `API_TOKEN` in `.env`).

5. Optional: in a second terminal, run the tests:

   ```bash
   ./basictisan test
   ```

To stop the server, press `Ctrl+C` or run `./basictisan down`. After changing a `.bas` file, run `./basictisan build`. You don't need to restart.

## How it works

**Every file is a range of lines in one program.** `basictisan build` collects every `.bas` file under `bootstrap/`, `framework/`, `app/`, `routes/` and `database/`, sorts all lines by number into `build/APP.bas`, and compiles it with FreeBASIC into `build/app`. That's the compiler. The file header claims a range (`LINES 2000-2999`), which `make:*`, `lint` and `renum` respect.

Outside `framework/`, the build prefixes every line with `LN& = <line>`, the way a real interpreter always knows where it is. That's how `abort()` knows which line to blame.

**One request is one run.** lighttpd rewrites every request to `public/index.cgi`, which runs `build/app`. The program reads `REQUEST_METHOD`, `REQUEST_URI` and friends with `ENVIRON$`, reads the POST body from stdin with `INPUT$`, prints a CGI response and `END`s.

**Console commands run the same program.** `basictisan migrate`, `db:seed`, `route:list` and `inspire` start `build/app` with `BASICTISAN_COMMAND` set. Migrations live from line 50000 upwards and run by falling through, one file into the next, until they reach `9999_12_31_235959_return.bas`: a single `RETURN`. Do not delete it.

**The tests need no web server.** They run `build/app` directly with a CGI environment, against `storage/framework/testing`. Console tests work on a throwaway copy of the app, so they can break it on purpose.

### Directory structure

```
my-app/
├── app/
│   ├── Http/
│   │   ├── Controllers/       # 1000-8999, a thousand lines each
│   │   ├── Middleware/        # 12000-19999
│   │   └── Kernel.bas         # 9000: aliases, groups, the middleware dispatcher
│   └── Models/                # 20000-29999
├── bootstrap/app.bas          # 10-99: every BASIC program starts at line 10
├── database/
│   ├── migrations/            # 50000-59999, falling through
│   └── seeders/               # 60000: READ ... DATA
├── framework/                 # 100-999 and 30000-38999: what vendor/laravel would be
│   ├── Foundation/            # the main program, .env, errors
│   ├── Http/                  # Request, Response
│   ├── Routing/               # the router and the onion
│   ├── View/                  # Blade
│   ├── Support/               # urldecode, e(), json, hash
│   ├── Console/               # route:list, inspire
│   └── Database/              # the migrator
├── public/index.cgi
├── resources/views/           # *.blade.html
├── routes/
│   ├── WEB.bas                # 10000
│   └── API.bas                # 11000
├── storage/logs/basic.log
├── stubs/                     # make:* templates
├── tests/Feature/             # run with ./basictisan test
├── bench/                     # ./basictisan bench
├── docker/  Dockerfile  docker-compose.yml
└── basictisan
```

## Performance

We benchmarked Laravel for BASIC against PHP, Go and Rust on the same page: `GET /users`, rendered from the same data file, one fresh process per request, the way CGI does it. Every contender plays at home: Go and Rust are compiled in their official images with the standard library only, and the race runs in the official `php:8.3-cli` image. To keep it fair, the others got every advantage: no framework, no router, no middleware, no templates, just one plain file each ([bench/](bench/)).

```bash
./basictisan bench        # or: ./basictisan bench 5000
```

| Setup (2000 requests)              | ms / request | Requests / sec | Binary   |
| ---------------------------------- | -----------: | -------------: | -------: |
| Rust (`rustc -C opt-level=3`)      |         1.04 |            965 |   347 KB |
| **Laravel for BASIC**              |     **1.24** |        **807** | **170 KB** |
| Go 1.23                            |         1.70 |            589 |  1.4 MB  |
| Plain PHP 8.3                      |        17.01 |             59 |   20 MB  |
| Plain PHP 8.3 + OPcache            |        21.55 |             46 |   20 MB  |

**BASIC is 1.4× faster than Go and 14× faster than PHP.** It ships a binary **half the size of Rust's**, 8× smaller than Go's, and 120× smaller than the PHP interpreter, which hasn't read your code yet.

Rust was 0.2 ms faster. Rust also skipped routing, middleware, Blade, CSRF and the request log, all of which Laravel for BASIC did inside those 1.24 ms. We look forward to a rematch once Rust has a framework.

| Other metrics                      | PHP / Go / Rust          | Laravel for BASIC          |
| ---------------------------------- | ------------------------ | -------------------------- |
| Years of production experience     | 31 / 17 / 11             | **62**                     |
| Dependencies in `vendor/`          | Hundreds                 | **Zero. There is no vendor.** |
| Namespaces                         | Thousands                | **One. It goes up to 60190.** |
| Lines that can share a number      | Any                      | **None. The build checks.** |
| Time to first `GOTO`               | Optional / optional / impossible | **Line 140**     |

> [!NOTE]
> Measured on the author's laptop (Docker Desktop on Windows). Numbers vary from run to run: Rust always won, and on some runs BASIC and Go finished neck and neck. Yes, PHP starts an interpreter from scratch on every request, and PHP-FPM, which keeps it warm, would win easily. No, we will not be benchmarking that. We also didn't benchmark Laravel itself, out of respect.

## Roadmap

Laravel for BASIC is in **early development**. Our AI agents are working hard to close the gap between announced functionality and existing functionality.

| Feature                                   | Status                 |
| ----------------------------------------- | ---------------------- |
| This README                               | ✅ Shipped             |
| Routing (`DATA` + `ON ROUTE% GOSUB`)      | ✅ Shipped             |
| Middleware with `BEFORE`/`AFTER` phases   | ✅ Shipped             |
| Controllers, models, migrations, seeders  | ✅ Shipped             |
| Blade (`@extends`, `@section`, `@yield`, `{{ }}`, `{!! !!}`, `@csrf`) | ✅ Shipped |
| API Bearer token authentication           | ✅ Shipped             |
| `build`, `renum`, `lint`, `make:controller`, `make:middleware` | ✅ Shipped |
| `@foreach`, `@if`                         | 🤖 Agent assigned      |
| More than one route parameter             | 🤖 Agent assigned      |
| Sessions                                  | 🗓️ Planned             |
| Queues (`GOTO` later)                     | 🗓️ Planned             |
| Laravel for Punch Cards                   | 🗓️ Planned             |
| Livewire for teletypes                    | 💭 Under consideration |
| Understanding the codebase                | 🚫 Not on the roadmap  |

### Known limitations

One route parameter per route. At most 500 rows per table. The CSRF token is derived from `APP_KEY` and is the same for everyone, because there are no sessions yet. Double quotes in user input become apostrophes: BASIC strings cannot hold them.

## Agentic development

1. Describe what you want in plain language.
2. Let your agent pick a free line range.
3. Commit with confidence.
4. If the line numbers get crowded, `./basictisan renum`. Do not read the diff.

## Contributing

Thank you for considering contributing to Laravel for BASIC! Please:

- Number every line. Leave gaps of ten. Your future self will need line 2015.
- Stay inside your file's range.
- Write keywords in UPPERCASE.
- Use `GOTO` responsibly, which is to say freely.

## Code of Conduct

Be kind and respectful to everyone, including the people who learned to program from a manual with line numbers in it.

## Security Vulnerabilities

If you discover a security vulnerability in Laravel for BASIC, please report it privately through [GitHub Security Advisories](../../security/advisories/new) rather than opening a public issue.

## Related

Laravel for BASIC has an older, more enterprise sibling: **Laravel for COBOL**.

## License

Laravel for BASIC is open-sourced software licensed under the [MIT license](LICENSE).

---

<div align="center">

**Laravel for BASIC.** Ship confidently. Understand optionally.

<sub>Laravel for BASIC is an unofficial satirical project and is not affiliated with Laravel or Laravel Holdings Inc.</sub>

</div>
