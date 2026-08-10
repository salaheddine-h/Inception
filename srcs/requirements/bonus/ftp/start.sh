#!/bin/bash

# Ila chi command fchlat, wa9ef script.
set -e

# Sna3 runtime folder lli vsftpd kay7taj bach ybda.
mkdir -p /var/run/vsftpd/empty

# Ila user mazal makaynch, sni3o.
if ! id "$FTP_USER"; then
    useradd -m "$FTP_USER"
    # 3ti password l FTP user.
    echo "$FTP_USER:$FTP_PASS" | chpasswd
fi

#Khlli ftpuser ykoun f group www-data.

usermod -aG www-data "$FTP_USER"

# Khlli WordPress howa owner dyal shared volume.
chown -R www-data:www-data /var/www/html
chmod -R 775 /var/www/html

echo "Starting FTP server..."
exec vsftpd /etc/vsftpd.conf