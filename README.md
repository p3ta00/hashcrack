# hashcrack

A standalone local hash cracker with clean output. Auto-detects the hash type,
routes to **hashcat** (latest release, installed for you) or **John the Ripper**
when hashcat can't load the format, and prints just the cracked credentials.

## Install

```bash
./install.sh
```

Installs `hashcrack` to a directory on your `PATH` and downloads the latest
hashcat. Use `--prefix DIR` to choose where, `--local` for `~/.local`, or
`--skip-hashcat` to install the tool only.

## Usage

```bash
hashcrack <hash|file>          # crack (auto-detect type)
hashcrack id <hash|file>       # identify hash type only
hashcrack update               # install/upgrade hashcat to latest
```

Common options: `-m <mode>` force hashcat mode, `-w <wordlist>`, `-r <rules>`,
`-j` force John, `--show` show cracked only, `-v` raw engine output, and
`-- <args>` to pass extra arguments straight to hashcat/john.

Example:

```
[*] target: hashes (4 hashes)
[+] type: MS SNTP (timeroast)  ->  hashcat -m 31300
[+] cracking with hashcat (-m 31300) done (2s)

[+] cracked 1/4:
      1115  P@ssw0rd!
```

## Requirements

`python3`, `curl`, and `7z` (p7zip). hashcat is installed/updated by
`hashcrack update`; John the Ripper is used if present.
