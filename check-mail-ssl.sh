#!/bin/bash

set -e

# Load .env
if [ -f .env ]; then
  set -o allexport
  source .env
  set +o allexport
else
  echo "❌ Missing .env file. Create one with HOST and WEBMAIL_HOST."
  exit 1
fi

check_ssl() {
  local host=$1
  local port=$2
  local starttls=$3
  local label=$4

  echo "🔹 Testing $label on $host:$port (${starttls:-Implicit SSL})..."

  if [ "$starttls" = "smtp" ]; then
    openssl s_client -starttls smtp -connect "$host:$port" < /dev/null 2>/dev/null |
      openssl x509 -noout -subject -dates || echo "❌ No certificate or connection failed"
  else
    openssl s_client -connect "$host:$port" < /dev/null 2>/dev/null |
      openssl x509 -noout -subject -dates || echo "❌ No certificate or connection failed"
  fi

  echo "--------------------------------------"
}

# Mail services
check_ssl "$HOST" 465   ""     "SMTP SSL (Implicit, port 465)"
check_ssl "$HOST" 587   "smtp" "SMTP STARTTLS (port 587)"
check_ssl "$HOST" 995   ""     "POP3 SSL (port 995)"
check_ssl "$HOST" 993   ""     "IMAP SSL (port 993)"

# Webmail HTTPS
echo "🔹 Testing Webmail HTTPS on $WEBMAIL_HOST:443..."
openssl s_client -connect "$WEBMAIL_HOST:443" < /dev/null 2>/dev/null |
  openssl x509 -noout -subject -dates || echo "❌ No certificate or connection failed"
echo "--------------------------------------"
