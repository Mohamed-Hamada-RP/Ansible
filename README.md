# Ansible Web Server Labs

This repository contains three Ansible examples that install Nginx on Ubuntu
hosts and publish static web content. The `Final-lab` example also renders a
Jinja2 template with a configurable message and the name of the host serving
the page. Its chat-style page is a static demonstration; it does not send or
store messages.

## Repository layout

- `Appling_on_Roles/` — deploys files from a role and restarts Nginx when the
  files change.
- `Appling_on_Handlers/` — uses an Ansible handler to restart Nginx only when
  package or file changes require it.
- `Final-lab/` — deploys the static files and renders `index.html.j2`, using
  values from `roles/web/vars/main.yml`.
- `inventory.ini` — the default inventory configured in `ansible.cfg`.
- `Dockerfile` — builds an Ubuntu SSH target for an isolated lab environment.
- `ScreenShots/` — screenshots of the lab runs and deployed page.

Each example has its own `site.yml` and `roles/web` role.

## Requirements

- Ansible installed on the control machine.
- Ubuntu targets reachable over SSH, with Python 3 and privilege escalation
  available.
- A public SSH key installed on each target that matches the private key at
  `~/.ssh/devops`, as configured in `ansible.cfg`.

Before running a playbook, update the example host addresses in `inventory.ini`
to match your targets. The default inventory uses the `web_servers` group.
Ansible connects as `hamada` and uses `become` by default.

## Run a lab

Run commands from the repository root:

```bash
ansible-playbook Appling_on_Roles/site.yml
ansible-playbook Appling_on_Handlers/site.yml
ansible-playbook Final-lab/site.yml
```

To check a playbook's syntax without connecting to hosts:

```bash
ansible-playbook --syntax-check Final-lab/site.yml
```

After the final lab succeeds, open a target host's web address in a browser.
The page displays the configured message and the serving host's inventory name.

## Docker lab target

The Dockerfile requires the public key corresponding to `~/.ssh/devops`:

```bash
docker build \
  --build-arg SSH_PUBLIC_KEY="$(cat ~/.ssh/devops.pub)" \
  -t ansible-target .
```

The image grants `hamada` passwordless sudo for Ansible privilege escalation.
Use it only as a disposable, isolated lab target; do not expose it to an
untrusted network or use it as a production image. Configure the inventory
addresses and SSH connectivity for however you run the container.

## Screenshots

### Deployed final-lab page

![Final Lab web page](ScreenShots/Applying_the_FinalLab_2.3.png)

### Successful final-lab run

![Successful Final Lab playbook run](ScreenShots/Final_Lap_1_after%20some%20edits.png)
