#!/bin/bash
URL=${1:-http://localhost:8081}
N=${2:-30}

echo "== $N requêtes vers $URL/server-info.php"
for i in $(seq 1 "$N"); do
  curl -s -H 'Connection: close' "$URL/server-info.php" | grep '^pod='
done | sort | uniq -c

echo
echo "== Session partagée : login puis 10 pages, quel que soit le pod"
JAR=$(mktemp)
curl -s -c "$JAR" -o /dev/null -d US_login=admin -d US_password=password "$URL/auth.php"
OK=0
for i in $(seq 1 10); do
  curl -s -b "$JAR" -H 'Connection: close' "$URL/home.php" | grep -q 'Shimano' && OK=$((OK+1))
done
echo "$OK/10 pages produits affichées en restant connecté"
rm -f "$JAR"
