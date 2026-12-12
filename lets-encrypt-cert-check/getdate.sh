#!/bin/bash

CERT="$1/fullchain.pem"

if [ -f "$CERT" ]; then
  openssl x509 -enddate -noout -in $CERT | grep notAfter | awk '{print $1,$2,$4}' | cut -b 10- | date +%s -f -
else
  echo "$CERT does not exist"
fi
