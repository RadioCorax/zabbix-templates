#!/bin/bash

CERT_DIR=/etc/letsencrypt/live/*

DOMAINS=($(find $CERT_DIR -maxdepth 1 -type d))
LAST=$((${#DOMAINS[@]} - 1))

declare -i IX=0

printf "[\n"

for DIR in ${DOMAINS[@]}; do
  printf "  {\n"
  printf "    \"{#DOMAIN}\": "
  printf "\"$DIR\""
  printf "\n"
  printf "  }"
  if [ $IX -lt $LAST ]; then
    printf ","
  fi
  printf "\n"
  IX+=1
done

printf "\n"
printf "]\n"
echo
