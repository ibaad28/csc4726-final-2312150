# CSC 4726 – Mini Office Server

## Student Information

- **Name:** Ibaad Ur Rehman
- **Registration Number:** 2312150
- **Section:** BSCS-7B
- **N:** 150

## Project Introduction

In this project, I created a small office server using Ubuntu (WSL2) with two teams: Sales and HR. Each team has its own users, group and shared folder. I used Linux commands and shell scripts to manage users, permissions and automatic backups.

## 1. Server Setup (setup.sh)

The `setup.sh` script creates two groups (`sales150` and `hr150`), four users and separate folders for both teams.

- Sales: ali150, sara150
- HR: omar150, zara150
- Team folders: `/srv/sales150` and `/srv/hr150`
- Backup folder: `/srv/backups` (root only)

**Command:**
```bash
sudo ./setup.sh 150
```

## 2. Backup Script (backup.sh)

The `backup.sh` script creates compressed backups of the selected team's folder. It checks whether the folder exists and saves the backup with the current date inside `/srv/backups`.

**Commands:**
```bash
sudo ./backup.sh sales150
sudo ./backup.sh hr150
```

## 3. User Access and Permissions

I tested team access by having ali150 create `target.txt` in the Sales folder with the line `sales target 100`. Then sara150 added `checked by sara`.

When omar150 tried to access the Sales folder, he received **Permission denied** because he belongs to the HR group.

## 4. Automatic Backups Using Cron

I added two jobs to root's crontab to back up both teams every day at 2:30 AM.

**Command to edit crontab:**
```bash
sudo crontab -e
```

**Cron jobs:**
```cron
30 2 * * * /bin/bash /home/ibaad/csc4726-final-2312150/backup.sh sales150
30 2 * * * /bin/bash /home/ibaad/csc4726-final-2312150/backup.sh hr150
```

Both jobs run automatically every day at 2:30 AM.

**To check the jobs and cron service:**
```bash
sudo crontab -l
sudo systemctl status cron
```

## 5. Restoring a Deleted File

I tested file restoration by deleting `target.txt` and recovering it from the backup.

**Restore command:**
```bash
sudo tar -xzf /srv/backups/sales150_$(date +%F).tar.gz -C /
```

**Check the restored file:**
```bash
sudo cat /srv/sales150/target.txt
```

The restored file contained both original lines, confirming that the backup worked.

## 6. Improvements for a Real Office Server

- Follow the 3-2-1 backup rule: keep three copies of data, use two storage types and store one copy offsite.
- Set up email notifications for backup failures.
- Give employees access only to the files they need.
- Use a UPS to protect the server during power failures.

## 7. Project Files

- `setup.sh` – Creates users, groups and folders.
- `backup.sh` – Creates compressed backups.
- `crontab.txt` – Contains scheduled backup jobs.
- `proof/accounts.txt` – User groups and folder permissions.
- `proof/access.txt` – Access and permission testing.
- `proof/backup.txt` – Backup testing and archive contents.
- `proof/cron.txt` – Cron service and scheduled jobs.
- `proof/restore.txt` – File deletion and restoration evidence.

## GitHub Repository

[CSC 4726 – Mini Office Server](https://github.com/ibaad28/csc4726-final-2312150)
