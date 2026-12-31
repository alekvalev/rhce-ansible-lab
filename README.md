# RHCE Ansible Lab

Ansible playbooks and lab configuration from my preparation for the
Red Hat Certified Engineer exam (EX294). I am RHCSA certified (November 2026).

## Lab

RHEL 10.2 virtual machines on KVM/libvirt, on a Fedora host.

| Host | IP | Group |
|---|---|---|
| ansible-control | 192.168.56.10 | control node |
| node1 | 192.168.56.11 | web |
| node2 | 192.168.56.12 | web |
| node3 | 192.168.56.13 | db |

Each VM has 2 vCPUs and 4 GB RAM. I reset the lab from snapshots and rebuild
the configuration from scratch for each practice set.

## Repository layout

- `infra/` - libvirt network, VM definitions and the snapshot reset script
- `ansible/set-NN/` - my solutions for each practice set
- `practice/` - practice material

## Set 07

| File | What it does |
|---|---|
| `ansible.cfg`, `inventory` | Project configuration and host groups |
| `sudo.yml` | Passwordless sudo for the automation user |
| `yumrepos.yml` | BaseOS and AppStream repositories, with GPG check on AppStream |
| `pkgs.yml` | Packages, a package group, updates and removals per host group |
| `site.yml` | Apache with services, firewall rules and a page built from Ansible facts |
| `mycoll/`, `galaxy/`, `vendor/` | Collection requirements with pinned versions and ranges |

## Set 08

This set uses the groups `dev` (node1) and `prod` (node2, node3).

| File | What it does |
|---|---|
| `privileges.yml` | Passwordless sudo, validated before install |
| `repos.yml` | BaseOS and AppStream repositories |
| `packages.yml` | Packages, a package group, updates and removals |
| `accounts.yml` | Groups and users, with the password in Ansible Vault |
| `web.yml` | Apache, firewall rules and a page built from Ansible facts |
| `storage.yml` | LVM, XFS and ext4 file systems, persistent mounts |

`accounts.yml` needs a `vault.yml` that defines `nina_password`.
`storage.yml` needs an empty disk at `/dev/vdb` on each node.

## Set 09

This set uses the groups `app` (node1, node2) and `db` (node3).

| File | What it does |
|---|---|
| `ansible.cfg`, `hosts` | Project configuration and host groups |
| `sudoers.yml` | Passwordless sudo, validated before install |
| `yumrepos.yml` | BaseOS and AppStream repositories in one file |
| `software.yml` | Packages, a package group, updates and removals |
| `users.yml` | A group, users, a system account and a removed account |
| `httpd.yml` | Apache, firewall rules and a page built from Ansible facts |
| `disks.yml` | LVM, ext4 and XFS file systems, persistent mounts |
| `content/requirements.yml` | Collection requirements with version ranges |
| `github-reqs.yml` | The same collections from GitHub, used while Galaxy was down |

`disks.yml` needs an empty disk at `/dev/vdb` on each node.

## Set 10

This set uses the groups `apps` (node1, node3) and `cache` (node2), both in `cluster`.

| File | What it does |
|---|---|
| `ansible.cfg`, `servers` | Project configuration and host groups |
| `privilege.yml` | Passwordless sudo, validated before install |
| `repositories.yml` | BaseOS and AppStream repositories, each in its own file |
| `packages.yml` | Packages, a package group, updates and removals |
| `accounts.yml` | A group, users, a system account and a removed account |
| `frontend.yml` | Apache, firewall rules and a page built from Ansible facts |
| `volumes.yml` | LVM, XFS and ext4 file systems, persistent mounts |
| `addons/requirements.yml` | Collection requirements with version ranges |
| `requirements-git.yml` | The same collections from GitHub, used while Galaxy was down |

`volumes.yml` needs an empty disk at `/dev/vdb` on each node.
The password in `accounts.yml` is only for this practice lab.

## Running it

The paths in `ansible.cfg` expect the set in `/home/ansibleproject/ansible`
on the control node. `yumrepos.yml` expects the RHEL 10 installation media to be
served over HTTP from the host at `http://192.168.56.1/rhel10/`.

```bash
cd /home/ansibleproject/ansible
ansible-galaxy collection install -r mycoll/requirements.yml -p mycoll
ansible-playbook sudo.yml -K
ansible-playbook yumrepos.yml
ansible-playbook pkgs.yml
ansible-playbook site.yml
curl http://node1.lab.example.com
```

Result:

```
Server node1.lab.example.com runs RHEL 10.2 with 2 CPUs
```
