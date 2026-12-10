# Anonymized lab submission

Passwords, WireGuard keys, TLS keys and certificates, the MySQL data directory,
and saved DNS state are local-only files. They must not be committed.
The `.example` files contain placeholders, not usable credentials.

## Configure a fresh checkout

1. Copy each `*.example` file to the same path without `.example`.
2. Replace every `REPLACE_WITH_...` value with a new local value:
   - Use the same database password in `shared/radius/bootstrap.sql`,
     `shared/radius/sql`, and `shared/radius-sql/sql`.
   - Match the student password in `shared/radius/student.sql` with the
     appropriate WPA supplicant configuration.
   - Match the RADIUS shared secret in `shared/radius/clients.conf` and
     `shared/hostapd-nac.conf`.
   - Configure fresh WireGuard keys and the actual VPN endpoint locally.
3. Generate new TLS keys and certificates for the algorithms configured in
   the lab. Install them at the paths referenced by MySQL, Nginx, FreeRADIUS,
   and WPA supplicant. Copy the matching CA certificates to the consumers
   under `shared/`. Certificate and key files are ignored by Git.
4. Set `mysql[volume]` in `lab.conf` to your local MySQL data directory.
   A new checkout starts without the existing database and DNS state;
   configure DNS accounts, zones, and policies locally as needed.

The publication cleanup preserves existing local configuration, certificates,
and database files. `radius.startup` now reads its client definition from
`shared/radius/clients.conf`, which is also local-only.
A fresh checkout requires the setup above before the lab can run.

## Previously published material

Removing files in a new commit does not remove them from older commits.
Previously published passwords and private keys must be replaced, including
updating the corresponding WireGuard peer and certificate trust settings.
History cleanup is a separate operation and cannot revoke copied credentials.

Before publishing, review `git diff --cached` and `git ls-files`.
Do not use `git add -f` to include ignored local files.
