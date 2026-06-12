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
hashcrack rules                # list / download rule lists
hashcrack update               # install/upgrade hashcat to latest
```

Common options: `-m <mode>` force hashcat mode, `-w <wordlist>`, `-r <rules>`,
`-j` force John, `--show` show cracked only, `-v` raw engine output, and
`-- <args>` to pass extra arguments straight to hashcat/john.

### Rules

`-r` accepts a path, a bundled hashcat rule name (e.g. `best66`, `dive`), or a
known rule list that's downloaded on first use:

```bash
hashcrack hashes -r ortts          # OneRuleToRuleThemStill (best all-rounder)
hashcrack hashes -r unicorn        # Unic0rn28 TheOneTrueUnicorn
hashcrack bcrypt.txt -r clem-small # tiny ruleset for slow hashes
hashcrack rules                    # list all available rules
hashcrack rules get ortts unicorn  # pre-download
```

Known names: `ortts`, `unicorn`, `unicorn-smol`, `unicorn-lorge`, `superunicorn`,
`clem-small`, `clem-medium`, `clem-large`, `nsa-dive`. Rules multiply keyspace,
so use large lists only on fast hashes (NTLM/MD5) and small ones on slow hashes.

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
