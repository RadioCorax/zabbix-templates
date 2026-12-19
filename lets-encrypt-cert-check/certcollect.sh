#!/bin/bash

CERT_DIR=/etc/letsencrypt/live/*

DOMAINS=($(find $CERT_DIR -maxdepth 1 -type d))
LAST=$((${#DOMAINS[@]} - 1))

declare -i IX=0

printf "[\n"

for DIR in ${DOMAINS[@]}; do
  DN=$(basename $DIR)
  CERT="$DIR/fullchain.pem"
  EX=""
  if [ -f "$CERT" ]; then
    EX=$(openssl x509 -enddate -noout -in $CERT | grep notAfter | awk '{print $1,$2,$4}' | cut -b 10- | date +%s -f -)
  else
    EX="no-cert-found"
  fi

  printf "  {\n"
  printf "    \"name\": \"$DN\",\n"
  printf "    \"expiry\": $EX \n"
  printf "  }\n"
  if [ $IX -lt $LAST ]; then
    printf ","
  fi
  printf "\n"
  IX+=1
done
printf "]\n"
echo