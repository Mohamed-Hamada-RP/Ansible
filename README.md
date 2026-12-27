# Ansible Day 1 Labs

Small Ansible examples for ad-hoc commands, playbooks, built-in modules, and
deploying a static page with Nginx.

## Files

- `adhoc.sh` — example ad-hoc commands, including a connectivity check.
- `hamada-first-playbook.yml` — refreshes the APT package cache on all
  inventory hosts.
- `explore-modules.yml` — creates a group and user, manages `/etc/motd`, and
  installs `curl` on the `web_servers` group.
- `modules.yml` — installs Nginx, copies `files/index.html` to the default web
  root, ensures the service is running, and checks the page response.
- `ScreenShots/` — screenshots from the module examples.

## Requirements

- Ansible installed on the control machine.
- SSH access to the target hosts and Python 3 on each host.
- Ubuntu or another Debian-based distribution for the playbooks that use APT.
- A remote account with sudo privileges. The playbooks request privilege
  escalation with `become`.

## Configure your inventory

Create an `inventory.ini` in the project root and replace the example address
with the address of a host you are authorized to manage:

```ini
[web_servers]
web1 ansible_host=192.0.2.10
```

`192.0.2.10` is a documentation-only example address. Set the SSH user and
private key using your own values; for example, pass `-u ubuntu` and
`--private-key ~/.ssh/id_ed25519` to Ansible commands below. Do not put private
key contents in the inventory or commit credentials to the repository.

## Run the playbooks

From the project root, test SSH connectivity and check playbook syntax:

```bash
ansible web_servers -i inventory.ini -u ubuntu \
  --private-key ~/.ssh/id_ed25519 -m ansible.builtin.ping

ansible-playbook -i inventory.ini --syntax-check hamada-first-playbook.yml
ansible-playbook -i inventory.ini --syntax-check explore-modules.yml
ansible-playbook -i inventory.ini --syntax-check modules.yml
```

Run a playbook against your configured hosts:

```bash
ansible-playbook -i inventory.ini -u ubuntu \
  --private-key ~/.ssh/id_ed25519 hamada-first-playbook.yml
ansible-playbook -i inventory.ini -u ubuntu \
  --private-key ~/.ssh/id_ed25519 explore-modules.yml
ansible-playbook -i inventory.ini -u ubuntu \
  --private-key ~/.ssh/id_ed25519 modules.yml
```

The Nginx playbook verifies that the page it serves contains `Day 1`. After it
completes, open the target host's address in a browser to view the page.

## Ad-hoc commands

The commands in `adhoc.sh` are examples. Update their inventory, SSH user, and
key arguments to match your setup before running them.
