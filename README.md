# Linux Fundamentals Project - Portfolio Website on AWS

Altafa Tul Nisa (70177700), BSRAI 4th Semester, University of Lahore.

Live server (check before viva - public IP changes after stop/start): http://54.206.103.191

A personal portfolio website running in a Docker container (nginx:alpine) on a hardened AWS EC2 Ubuntu server. Bash scripts and cron automate deployment, health checks, and backups.

## Build and run locally / on EC2
```bash
docker build -t mysite:1.0 .
docker run -d --name portfolio --restart unless-stopped -p 80:80 mysite:1.0
curl -I http://localhost
```

## Deploy on EC2
```bash
chmod 750 scripts/*.sh
./scripts/deploy.sh
./scripts/healthcheck.sh
./scripts/backup.sh
```

## Cron
```cron
*/5 * * * * /home/ubuntu/linux-fundamentals-project-70177700/scripts/healthcheck.sh >> /home/ubuntu/logs/cron.log 2>&1
0 2 * * * /home/ubuntu/linux-fundamentals-project-70177700/scripts/backup.sh >> /home/ubuntu/logs/cron.log 2>&1
```

## Hardening measures
1. System updated; unattended-upgrades enabled.
2. SSH key-only: PermitRootLogin no, PasswordAuthentication no.
3. UFW: default deny incoming, allow outgoing, allow only SSH and 80.
4. Only needed ports open; Docker publishes only port 80.
5. Unnecessary packages/services removed or disabled (list what you actually did).
6. Failed SSH logins monitored from auth logs.
7. Least privilege: key 400, scripts 750, no secrets in repo/image.
8. Lynis audit run; applied suggestion: WRITE THE ONE YOU APPLIED.
