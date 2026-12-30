# CSC 4726 – Mini Office Server

## Student Information

- **Name:** Ibaad Ur Rehman
- **Registration Number:** 2312150
- **Section:** BSCS-7B
- **N:** 150

## 1. setup.sh

The `setup.sh` script creates two teams: Sales and HR. It creates their users, groups, and separate folders with the correct permissions.

**Command to run:**
```bash
sudo ./setup.sh 150
```

**Example:** After running this command, Ali and Sara become members of `sales150`, while Omar and Zara become members of `hr150`.

## 2. backup.sh

The `backup.sh` script creates a compressed backup of the selected team's folder and saves it inside `/srv/backups`.

**Commands to run:**
```bash
sudo ./backup.sh sales150
sudo ./backup.sh hr150
```

**Example:** Running `sudo ./backup.sh sales150` creates a backup file like:

```text
/srv/backups/sales150_2026-12-30.tar.gz
```

## 3. Example of Team Access

- Ali creates a file named `target.txt` in the Sales folder.
- Ali writes `sales target 100` in the file.
- Sara adds `checked by sara` to the same file.
- Omar tries to access the Sales folder but gets **Permission denied** because he belongs to the HR team.

This shows that team members can share files while other teams cannot access them.

## 4. Cron Jobs

The following two jobs are added to the root user's crontab:

```cron
30 2 * * * /bin/bash /home/ibaad/csc4726-final-2312150/backup.sh sales150
30 2 * * * /bin/bash /home/ibaad/csc4726-final-2312150/backup.sh hr150
```

**Explanation:** Both teams are backed up automatically every day at 2:30 AM. The first job backs up Sales, and the second job backs up HR.

## 5. Improvements for a Real Office Server

- I would set up email notifications whenever a backup fails.
- I would give employees access only to files related to their jobs.
- I would keep older versions of important files so they can be recovered if someone accidentally changes or deletes them.
- I would use a UPS to protect the server from sudden power cuts.

## 6. Project Evidence

The `proof` folder contains evidence of:

- User accounts and folder permissions.
- Team access and permission errors.
- Backup creation and backup contents.
- Cron service and scheduled jobs.
- Deleted file restoration.

## GitHub Repository

https://github.com/ibaad28/csc4726-final-2312150

