#!/bin/bash
set -e

chown -R mysql:mysql /var/lib/mysql

# Phase 1 — temporary startup for initialization only
mysqld --user=mysql --skip-networking &
MYSQL_PID=$!

# Wait until ready
until mysqladmin ping -h localhost --silent; do
    sleep 1
done

# Setup database and users
echo "Setting up database..."
mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS $MYSQL_DATABASE;
CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';
GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';
FLUSH PRIVILEGES;
EOF

# Phase 2 — stop temporary mysqld
echo "Stopping temporary MariaDB..."
kill $MYSQL_PID
wait $MYSQL_PID

# Phase 3 — start MariaDB as PID 1 foreground
echo "Starting MariaDB as PID 1..."
exec mysqld --user=mysql