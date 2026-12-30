
#!/bin/bash

# Check whether a team name was provided
if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

TEAM="$1"
SOURCE="/srv/$TEAM"

# Check whether the team folder exists
if [ ! -d "$SOURCE" ]; then
    echo "/srv/$TEAM does not exist"
    exit 1
fi

# Generate today's date
DATE=$(date +%F)

# Create backup filename
BACKUP="/srv/backups/${TEAM}_${DATE}.tar.gz"

# Create compressed backup
tar -czf "$BACKUP" "$SOURCE"

# Display backup location
echo "Backup saved to $BACKUP"
