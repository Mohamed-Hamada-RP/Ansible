

# Update the inventory, SSH user, and private key for your environment.
ansible web_servers -i inventory.ini -u ubuntu \
  --private-key ~/.ssh/id_ed25519 -m ansible.builtin.ping

# Use -b to run the command with privilege escalation (prints "root").
ansible web_servers -i inventory.ini -u ubuntu \
  --private-key ~/.ssh/id_ed25519 -b \
  -m ansible.builtin.command -a "whoami"
