# Workstation Bootstrap

This repository contains scripts and templates to bootstrap and manage your macOS developer workstation.

## Contents

- `bootstrap.sh` → Installs tools, configures shell, and prepares workstation.
- `uninstall.sh` → Cleans up installed tools and configs.
- `client-template/` → Standard starter template for new client projects.

## Usage

### Bootstrap your workstation

```bash
git clone git@github.com:<your-org-or-user>/workstation-bootstrap.git ~/dev/setup/workstation-bootstrap
cd ~/dev/setup/workstation-bootstrap
./bootstrap.sh
```

### Create a new client workspace

```bash
mkdir -p ~/clients/<client-name>
cp -r ~/dev/setup/workstation-bootstrap/client-template/* ~/clients/<client-name>/
cd ~/clients/<client-name>
direnv allow
asdf install
```

### Remove everything (use with caution)

```bash
cd ~/dev/setup/workstation-bootstrap
./uninstall.sh
```

---
