# Repository architecture

```mermaid
flowchart TD
    A[Public workspace files] --> E[Public GitHub repository]
    B[Protected local account record] --> C[Local SSH authentication]
    B --> D[Local GPG signing]
    C --> E
    D --> E
    B -. secrets stay local .-> F[Outside repository]
    E --> G[Robot and fleet verification]
```

The repository contains only public workspace material. Credentials, account names, key files, fingerprints, and passphrases remain outside this repository.
