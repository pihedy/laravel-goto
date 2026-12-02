<?php
// bench/users.php - the same GET /users page, in plain PHP. No framework,
// no Composer, no Laravel. The fairest fight PHP will ever get.
$rows = '';
$n = 0;
$fh = fopen(getenv('DB_DATABASE') . '/users.dat', 'r');
while (($r = fgetcsv($fh, escape: '')) !== false) {
    $n++;
    $id = htmlspecialchars($r[0]);
    $rows .= "<tr><td>$id</td><td><a href=\"/users/$id\">" . htmlspecialchars($r[1])
           . "</a></td><td>" . htmlspecialchars($r[2]) . "</td></tr>\n";
}
fclose($fh);
header('Content-Type: text/html; charset=utf-8');
echo "<!DOCTYPE html><html><body><p>$n RECORDS FOUND</p><table>$rows</table>",
     "<form method=\"POST\" action=\"/users\"><input type=\"hidden\" name=\"_token\" value=\"",
     substr(hash('sha256', 'csrf'), 0, 24), "\"></form><p>READY.</p></body></html>\n";
