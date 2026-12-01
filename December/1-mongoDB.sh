#!/bin/bash

source ./common.sh

MongoDB

 systemctl enable --now mongod
 Valid $? "Enabling and starting mongodb"

 sed -i 's/127.0.0.1/0.0.0.0/g' /etc/mongod.conf
 Valid $? "configuring the Host server"

 systemctl restart mongod
 Valid $? "Restarting the mongodb"

 print_total_time