# Local setup

This repository does not include an automated account-setup script. Keep the protected account record and private keys outside this repository. Run `scripts\verify-environment.ps1` to check local Git, SSH, and GPG tools.

Configure Git identity from the verified account record and use only the GitHub-generated noreply address. Local OpenPGP signing uses `gpg-wrapper.cmd`, which reads the passphrase from the protected account record; it does not install keys or change GitHub account settings. Verify each signed commit locally and with GitHub.

```mermaid
sequenceDiagram
    participant Owner
    participant LocalGit
    participant Secrets
    participant GPG
    participant GitHub
    Owner->>GitHub: Verify account and noreply address
    Owner->>LocalGit: Apply verified identity
    LocalGit->>Secrets: Read locally
    LocalGit->>GPG: Sign with protected key
    GPG->>GitHub: Verify signed commit
```
