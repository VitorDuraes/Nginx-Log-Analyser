#!/bin/bash

#Define o arquivo de log(pra ficar facil mudar depois se precisar)
LOG_FILE="access.log"

echo "=== Top 5 IP addresses with the most request: ==="
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5 | awk '{ print $2 " - " $1 " requests" }'

echo ""
echo "=== Top 5 most requested paths: ==="
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5

echo ""
echo "=== Top 5 most response status code: ==="
awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5

echo ""
echo "=== Top 5 User Agents: ==="
#Aqui usamos o -F\" para separar por aspas
awk -F\" '{print $6}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5
