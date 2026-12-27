# Ansible Day 2 Labs

Hands-on Ansible examples covering loops, registered results, conditions, tags,
and variables. The included Dockerfile provides a local Ubuntu SSH target for
practice; do not use this intentionally permissive lab image in production.

## Requirements

- Docker
- Ansible on the control machine
- An SSH key pair (the public key is passed to the image at build time)

The examples use APT and are intended for Ubuntu/Debian targets.

## Start the local lab hosts

From the repository root, build the target image using your public key:

```bash
docker build \
  --build-arg SSH_PUBLIC_KEY="$(cat ~/.ssh/id_ed25519.pub)" \
  -t ansible-lab-target .
```

Start two containers on separate local SSH ports:

```bash
docker run -d --name ansible-host1 -p 127.0.0.1:2222:22 ansible-lab-target
docker run -d --name ansible-host2 -p 127.0.0.1:2223:22 ansible-lab-target
```

The [inventory.ini](./inventory.ini) targets these ports. The default SSH key
path is `~/.ssh/devops`, configured in [ansible.cfg](./ansible.cfg). Either
copy/use a key at that path or override it in Ansible commands:

```bash
ansible web_servers -m ansible.builtin.ping \
  --private-key ~/.ssh/id_ed25519
```

To stop and remove the lab containers when finished:

```bash
docker rm -f ansible-host1 ansible-host2
```

## Playbooks

| File | Demonstrates |
| --- | --- |
| [loops.yml](./loops.yml) | Looping over packages and per-item package states |
| [register.yml](./register.yml) | Capturing a task result and conditionally restarting a service |
| [tags.yml](./tags.yml) | Selecting tasks with tags; the `always` task runs by default |
| [when.yml](./when.yml) | Conditional tasks based on OS facts and a Boolean variable |
| [variables-playbook.yml](./variables-playbook.yml) | Variables declared in a play |
| [variables-inventory.yml](./variables-inventory.yml) | Variables supplied by inventory or the command line |

All playbooks target the `web_servers` group. `ansible.cfg` also enables
privilege escalation, which is needed for package and service changes.

## Validate and run

Check syntax without connecting to hosts:

```bash
ansible-playbook --syntax-check loops.yml
ansible-playbook --syntax-check register.yml
ansible-playbook --syntax-check tags.yml
ansible-playbook --syntax-check when.yml
ansible-playbook --syntax-check variables-playbook.yml
ansible-playbook --syntax-check variables-inventory.yml
```

Run a playbook:

```bash
ansible-playbook loops.yml
```

Run only tasks tagged `install`, or supply variable values on the command line:

```bash
ansible-playbook tags.yml --tags install
ansible-playbook variables-inventory.yml \
  -e package_name=nginx -e package_version=present
```

The inventory defaults set `package_name` to `nginx` and
`package_version` to `present`; command-line extra variables override them.

## Lab safety

The container grants its `hamada` account passwordless sudo to make the
exercises straightforward. Keep these containers local and disposable. The
Docker build requires a public SSH key; never pass or commit a private key.
