#!/bin/bash
yum update -y

# Install MySQL client for DB administration
yum install -y mysql

# Set a custom prompt so you know you're on the Bastion
echo 'export PS1="[BASTION HOST] \u@\h:\w$ "' >> /etc/bashrc