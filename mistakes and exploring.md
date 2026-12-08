# researching about the concepts
- used AI, particularly gemini, to learn the concepts. as in inventory, vault, and some CLI instructions
- took some time to learn inventory and vaults.
- ansible was using ```all.caetgory_1.hosts[0]``` which is ```server1``` not ```all.caetgory_1.hosts[0].IP_address```, wanted to customise it, just found out it expects ```all.caetgory_1.hosts[0].ansible_host```. the error 
```
[ERROR]: Task failed: Failed to connect to the host via ssh: ssh: Could not resolve hostname server1: Name or service not known
Origin: <adhoc 'ping' task>

{'action': 'ping', 'args': {}, 'timeout': 0, 'async_val': 0, 'poll': 15}

server1 | UNREACHABLE! => {
    "changed": false,
    "msg": "Task failed: Failed to connect to the host via ssh: ssh: Could not resolve hostname server1: Name or service not known",
    "unreachable": true
}
```
- i made a mistake on the 1st user i created first time for ansible, created a new one and forgot to add it to root group, added it.

- made a rookie mistake hahaha. i generated the public/private keys in the ssh server(managed node), kept them there and only brought the public key into control node, later i realised that it's literally the opposite, fixed it.

- used ```username``` and ```password``` instead of ```ansible_user``` and ```ansible_password``` fixed it, and removed password since we've disabled it anyway. and again, simply used private_key in vault instead of ```ansible_ssh_private_key_file```.

- i have this error and i don't understand what it means 
```
[ERROR]: Task failed: Failed to connect to the host via ssh: ssh_askpass: exec(/usr/bin/ssh-askpass): No such file or directory
Host key verification failed.
Origin: <adhoc 'ping' task>

{'action': 'ping', 'args': {}, 'timeout': 0, 'async_val': 0, 'poll': 15}

server1 | UNREACHABLE! => {
    "changed": false,
    "msg": "Task failed: Failed to connect to the host via ssh: ssh_askpass: exec(/usr/bin/ssh-askpass): No such file or directory\r\nHost key verification failed.",
    "unreachable": true
}
```
so i asked AI, it says since it's first time control node is ssh'ing the ssh server, it must be known to it locally in control node via ```/home/$USERNAME/.ssh/known_hosts```, so it told me to use ```ssh-keyscan -H $SSHD_SERVER_IP > ~/.ssh/known_hosts``` so it populates ```/home/$USERNAME/.ssh/known_hosts``` and i did.



after this point i got the ping:pong back


- i thought ```ansible.builtin.user``` creates the group if doesn't exist, so added another task to [site.yml](./implementation/site.yml) to ensure the groups exist ahead the execution of user creation.

- ansible's loop accepts lists not dictionaries(nested manifests), which makes sense, fixed [vault](./implementation/inventory/group_vars/category_1/vault.yml)'s users_tobe_created to a flat list.

- passed a list to ```ansible.posix.acl.entry``` fixed it and turned it into a loop 