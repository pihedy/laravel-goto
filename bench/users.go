// bench/users.go - the same GET /users page, in Go. Standard library only.
package main

import (
	"bufio"
	"encoding/csv"
	"fmt"
	"html"
	"os"
	"strings"
)

func main() {
	f, err := os.Open(os.Getenv("DB_DATABASE") + "/users.dat")
	if err != nil {
		panic(err)
	}
	defer f.Close()
	recs, err := csv.NewReader(f).ReadAll()
	if err != nil {
		panic(err)
	}
	var rows strings.Builder
	for _, r := range recs {
		id := html.EscapeString(r[0])
		fmt.Fprintf(&rows, "<tr><td>%s</td><td><a href=\"/users/%s\">%s</a></td><td>%s</td></tr>\n",
			id, id, html.EscapeString(r[1]), html.EscapeString(r[2]))
	}
	w := bufio.NewWriter(os.Stdout)
	defer w.Flush()
	fmt.Fprint(w, "Content-Type: text/html; charset=utf-8\n\n")
	fmt.Fprintf(w, "<!DOCTYPE html><html><body><p>%d RECORDS FOUND</p><table>%s</table>", len(recs), rows.String())
	fmt.Fprint(w, "<form method=\"POST\" action=\"/users\"><input type=\"hidden\" name=\"_token\" value=\"x\"></form><p>READY.</p></body></html>\n")
}
