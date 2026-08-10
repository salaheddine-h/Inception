#!/bin/bash

# Ila chi command fchlat, wa9ef script.
set -e

cd /var/www/html

echo "Waiting for MariaDB to be fully ready..."

# mysql = programme bash kayhder m3a MariaDB.
#
# -h = Host (fin kayna MariaDB)
# -u = User
# -p = Password
# -e = Execute had SQL command bla ma ndkhol l mysql shell.
#
# until = b9a 3awed had command hta tnj7.
#
# SELECT 1 = simple SQL query bash n3rf wach MariaDB
# katsma3 l requests. Ma bghinach data, bghina ghir ntestiw connection.

until mysql \
    -h "$DB_HOST" \
    -u "$DB_USER" \
    -p"$DB_PASS" \
    -e "SELECT 1"
do
    # MariaDB mazal mawjdach.
    # Tsenna 2 seconds, b3d 3awed jarrb.
    sleep 2
done

echo "MariaDB is fully ready."

# Download WordPress if not exists
# Core = WordPress aslo
if [ ! -f wp-login.php ]; then
    echo "Downloading WordPress..."
    wp core download --allow-root
fi

# Create wp-config.php if missing
if [ ! -f wp-config.php ]; then
    echo "Creating wp-config.php..."
    wp config create \
        --dbname="$DB_NAME" \
        --dbuser="$DB_USER" \
        --dbpass="$DB_PASS" \
        --dbhost="$DB_HOST" \
        --allow-root

    # Tell WordPress where Redis is.
    wp config set WP_REDIS_HOST redis --allow-root
    # Redis port.
    wp config set WP_REDIS_PORT 6379 --raw --allow-root
    # phpredis = Chno extension li ghadi nhder biha m3a Redis?
    wp config set WP_REDIS_CLIENT phpredis --allow-root
fi

# Check if WordPress is already installed in the database.
if ! wp core is-installed --allow-root; then
    echo "Installing WordPress..."
    # Finish the initial WordPress setup.
    # Create database tables and the administrator account.
    wp core install \
        --url="$SITE_URL" \
        --title="$SITE_TITLE" \
        --admin_user="$ADMIN_USER" \
        --admin_password="$ADMIN_PASS" \
        --admin_email="$ADMIN_EMAIL" \
        --skip-email \
        --allow-root
else
    echo "WordPress already installed."
fi

# Install Redis plugin if not exists
if [ ! -d wp-content/plugins/redis-cache ]; then
    echo "Installing Redis Cache plugin..."
    wp plugin install /tmp/redis-cache.zip --activate --allow-root
else
    echo "Redis plugin already present."
    wp plugin activate redis-cache --allow-root || true
fi

# Enable Redis cache
rm -f wp-content/object-cache.php
wp redis enable --allow-root || true

chown -R www-data:www-data /var/www/html

echo "Starting PHP-FPM..."

exec php-fpm8.2 -F