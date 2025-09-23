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

4. Update `.gitconfig` inside this folder with the client-specific Git identity:

    ```ini
    [user]
        name = Your Name (Client)
        email = your.email@client.com
    ```

5. Add an `includeIf` block to your global `~/.gitconfig` (only once per client)
    
    ```ini
    [includeIf "gitdir:~/clients/<client-name>/"]
        path = ~/clients/<client-name>/.gitconfig
    ```
    
    From now on, any repo inside `~/clients/<client-name>/` will automatically use this Git identity


## Optional

- Add a `docker-compose.yml` if you need shared infra (e.g., DB, cache).
- Add a `Makefile` to standardize commands (setup, build, test).
- Use `.envrc.local` for sensitive environment variables (gitignored).
- Add specific settings to this client's `.gitconfig` like
    - GPG commit signing
    - `sshCommand` override, to avoid having to generate aliases for each ssh key
    - 
        ```ini
        [core]
            sshCommand = ssh -i ~/path/to/specific/ssh/private/key -F /dev/null
        ````
