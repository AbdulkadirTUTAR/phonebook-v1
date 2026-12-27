#!/bin/bash

dnf update -y
dnf install -y pip
pip3 install flask==2.3.3
pip3 install flask_mysql
dnf install -y git

TOKEN=${user-data-git-token}
USER=${user-data-git-user}

cd /home/ec2-user && git clone https://$TOKEN@github.com/$USER/phonebook-v1.git

export MYSQL_DATABASE_HOST=${db_e}

python3 /home/ec2-user/phonebook-v1/phonebook-app.py
