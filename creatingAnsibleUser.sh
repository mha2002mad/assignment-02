#!/bin/bash
# creating the user, -m creates the home directory
# expllicit for this user in /home/<username>/
# which in our case is, /home/ansibleuser/ 
sudo useradd -m ansibleuser

# user on creation os locked, meaning you can't impersonate it switch to it
# because it has no passwords, so we change the password
sudo -S passwd ansibleuser

# permitRootLogin in SSHD server is set to no, which means the root user
# is not accessible for SSH, so we add this user to root group so he can
# access root previlidges
sudo usermod -aG sudo ansibleuser