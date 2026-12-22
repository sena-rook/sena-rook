# Security

- Keep private keys outside the repository.
- Store passphrases only in the restricted local secrets file.
- Require passphrase-protected Ed25519 SSH keys.
- Require passphrase-protected OpenPGP signing keys.
- Never print, screenshot, or copy secret values into documentation.
- Verify local signatures and SSH authentication after every key rotation.
