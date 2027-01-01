#!/bin/bash

# Update system packages
dnf update -y

# Install Apache
dnf install -y httpd

# Start and enable Apache
systemctl enable httpd
systemctl start httpd

# Create backend webpage
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Apache Backend Server</title>
</head>
<body>
    <h1>Apache Backend Server is Running!</h1>
    <h2>Server: $(hostname)</h2>
    <p>Cloud Computing Assignment 02</p>
    <p>Managed using Terraform</p>
</body>
</html>
EOF

# Set permissions
chmod 644 /var/www/html/index.html
