# Client Workspace Template

This is the standard structure for a new client project.

## Setup

1. Copy this folder into `~/clients/<client-name>`:

   ```bash
   mkdir -p ~/clients/<client-name>
   cp -r ~/dev/setup/workstation-bootstrap/client-template/* ~/clients/<client-name>/
   cd ~/clients/<client-name>
   ```

2. Allow direnv and install runtimes:

   ```bash
   direnv allow
   asdf install
   ```

3. Update `.envrc` with client-specific variables.

## Optional

- Add a `docker-compose.yml` if you need shared infra (e.g., DB, cache).
- Add a `Makefile` to standardize commands (setup, build, test).
- Use `.envrc.local` for sensitive environment variables (gitignored).
