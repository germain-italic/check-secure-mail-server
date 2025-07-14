# check-secure-mail-server

Simple Bash script to check SSL/TLS certificates on common mail service ports (SMTP, POP3, IMAP) and a webmail HTTPS endpoint.

## Features

- Checks implicit SSL (ports 465, 993, 995)
- Checks STARTTLS on SMTP (port 587)
- Checks HTTPS for webmail
- Displays certificate subject and validity dates

## Usage

1. Clone the repository
2. Create a `.env` file (example with Gmail):

```bash 
HOST=smtp.gmail.com
WEBMAIL_HOST=mail.google.com
```


3. Run the script:

```bash
chmod +x check-mail-ssl.sh
./check-mail-ssl.sh
```

Output:

```bash
germain@nuc13:~/dev/check-secure-mail-server$ ./check-mail-ssl.sh 
🔹 Testing SMTP SSL (Implicit, port 465) on smtp.gmail.com:465 (Implicit SSL)...
subject=CN = smtp.gmail.com
notBefore=Jun 23 08:41:31 2025 GMT
notAfter=Sep 15 08:41:30 2025 GMT
--------------------------------------
🔹 Testing SMTP STARTTLS (port 587) on smtp.gmail.com:587 (smtp)...
subject=CN = smtp.gmail.com
notBefore=Jun 23 08:41:31 2025 GMT
notAfter=Sep 15 08:41:30 2025 GMT
--------------------------------------
🔹 Testing POP3 SSL (port 995) on smtp.gmail.com:995 (Implicit SSL)...
subject=CN = smtp.gmail.com
notBefore=Jun 23 08:41:31 2025 GMT
notAfter=Sep 15 08:41:30 2025 GMT
--------------------------------------
🔹 Testing IMAP SSL (port 993) on smtp.gmail.com:993 (Implicit SSL)...
subject=CN = smtp.gmail.com
notBefore=Jun 23 08:41:31 2025 GMT
notAfter=Sep 15 08:41:30 2025 GMT
--------------------------------------
🔹 Testing Webmail HTTPS on mail.google.com:443...
subject=CN = mail.google.com
notBefore=Jun 23 08:42:14 2025 GMT
notAfter=Sep 15 08:42:13 2025 GMT
```

### Notes
- Requires openssl
- Do not commit your .env file