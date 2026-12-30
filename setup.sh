
#!/bin/bash

# Check whether N was provided
if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"

# Create department groups if they do not exist
getent group "sales$N" >/dev/null || groupadd "sales$N"
getent group "hr$N" >/dev/null || groupadd "hr$N"

# Create department users if they do not exist
id "ali$N" >/dev/null 2>&1 || useradd -m -s /bin/bash -g "sales$N" "ali$N"
id "sara$N" >/dev/null 2>&1 || useradd -m -s /bin/bash -g "sales$N" "sara$N"
id "omar$N" >/dev/null 2>&1 || useradd -m -s /bin/bash -g "hr$N" "omar$N"
id "zara$N" >/dev/null 2>&1 || useradd -m -s /bin/bash -g "hr$N" "zara$N"

# Create team folders with correct ownership and permissions
mkdir -p "/srv/sales$N" "/srv/hr$N"

chown root:"sales$N" "/srv/sales$N"
chown root:"hr$N" "/srv/hr$N"

chmod 2770 "/srv/sales$N" "/srv/hr$N"

# Create root-only backup folder
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "Office server setup completed successfully."
