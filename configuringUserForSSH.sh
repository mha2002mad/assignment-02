#!/bin/sh

# generate the key pair for the user
# not they're in /HOME/$USERNAME/.ssh/ in the control node(ssh client machine)
ssh-keygen -t ed25519
#
#
# here we move over to the ssh server(managed node).
#
# 
#switching to the user
sudo su - ansible
# enter the password for the user when prompted

# generating the public key for the user that satisfies 
# the SSHD server requirements,
# which is to have the public key in the authorized_keys file
cat $Publickey > /home/ansible/.ssh/authorized_keys

sudo systemctl reload ssh.service