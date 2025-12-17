#!/bin/bash
# Update the system
yum update -y

# Install Apache Web Server and PHP
yum install -y httpd php php-mysqlnd

# Install MySQL 8.0 client to interact with RDS
rpm -ivh https://dev.mysql.com/get/mysql80-community-release-el7-3.noarch.rpm
yum install -y mysql-community-client

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Create a simple PHP health check/home page
echo "<?php phpinfo(); ?>" > /var/www/html/index.php

# Optional: Add a test connection script to verify RDS
cat <<EOF > /var/www/html/db_test.php
<?php
\$conn = new mysqli('YOUR_RDS_ENDPOINT', 'admin', 'YOUR_PASSWORD', 'myappdb');
if (\$conn->connect_error) {
    die("Connection failed: " . \$conn->connect_error);
}
echo "Connected successfully to RDS!";
?>
EOF