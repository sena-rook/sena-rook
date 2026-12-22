$ErrorActionPreference = 'Stop'

foreach ($command in @('git.exe', 'ssh.exe', 'ssh-keygen.exe')) {
    if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
        throw "Required command is missing: $command"
    }
}

$gpgPath = if (Get-Command gpg.exe -ErrorAction SilentlyContinue) {
    (Get-Command gpg.exe).Source
} else {
    'C:\Program Files\Git\usr\bin\gpg.exe'
}
if (-not (Test-Path -LiteralPath $gpgPath -PathType Leaf)) {
    throw "Required command is missing: $gpgPath"
}

git --version
ssh -V
& $gpgPath --version | Select-Object -First 1
