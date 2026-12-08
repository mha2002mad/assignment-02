# assignment 2
## name
mhamad osman hasan
## date
7/12/2026

# installation procedure
see the [tutorial](https://docs.ansible.com/projects/ansible/latest/installation_guide/installation_distros.html)  i used for ansible installation instructions

# confirmation
after running ```ansible --version``` i got
```
ansible [core 2.21.5]
  config file = /etc/ansible/ansible.cfg
  configured module search path = ['/home/mhamad/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /usr/lib/python3/dist-packages/ansible
  ansible collection location = /home/mhamad/.ansible/collections:/usr/share/ansible/collections
  executable location = /usr/bin/ansible
  python version = 3.14.4 (main, Aug 20 2026, 10:41:58) [GCC 15.2.0] (/usr/bin/python3)
  jinja version = 3.1.6
  pyyaml version = 6.0.3 (with libyaml v0.2.5)
```
the VMware VM OS details: 
```
...
VERSION_ID="22.04"
VERSION="22.04.5 LTS (Jammy Jellyfish)"
...
```

# AI usage
AI has been used, namingly gemini and google. used them to learn how concepts and their applications works then try to solve my concern with. however, there're some exceptions, as in errors that i coulldn't understand, i gave it to them and asked what is the problem, told me the problem, understood, fixed.


# playbook explaination and idempontsy
refer to the [playbook](./implementation/site.yml), tasks are explained via comments. refer to this [file](./evidence/playbook-exec.txt) to verify idempontsy 


# running this playbook on a clean VM.
1. there must be 2 machines that can ping each other.
2. install ```python > 3.00``` on both machines
3. install ```ansible``` on the desired machine that will turn into the control node
4. on the managed node
      - on the server machine(managed node) execute instructions stated [here](./creatingAnsibleUser.sh)

      - copy the ```~/.ssh/id_ed25519.pub``` from the control node to the ssh server machine(managed node), to ```/home/$ANSIBLE_ACCESS_USER/.ssh/authorized_keys``` in managed node as stated [here](/configuringUserForSSH.sh)

      - uncomment ```permitRootLogin``` and ```passwordAuthentication``` to no, and ```pubKeyAuthentication``` to yes in ```/etc/ssh/sshd_config``` and make sure ```/etc/ssh/sshd_config.d``` configs aren't overriding your custom configuration, or simply remove or comment ```Include /etc/ssh/ssh_config.d/*```. then run ```sudo systemctl reload ssh.service``` later ```sudo sshd -T``` to confirm your configuration from the live ssh server config.

5. on the control node
      - run ```ssh-keygen -t ed25519```, will generate a public and a private key on your control node in ```~/.ssh/```
      
      - run ```keyscan -H $SSH-SERVER-IP-ADDRESS > ~/.ssh/known_hosts```, this will introduce the ssh server(managed node) to your ssh-client machine(control node)

6. [here](./implementation/inventory/inventory.yml) update the IP address of the server1 to your SSH server(managed node) IP address. create a file named ```.pwd``` in ```/implementation``` and write your password or given password to decrypt the vault.

7. decrypt [this file](./implementation/inventory/host_vars/server1/vault.yml) or make your own and point ```ansible_ssh_private_key_file``` to your ```~/.ssh/id_ed25519```

8. here i think the replication is a go!. you can navigate to ```/ansible``` directory an execute the playbook.