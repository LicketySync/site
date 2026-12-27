+++
title = "Installing on Linux"
description = "Which file you need, how to install and open it, where updates come from and how to remove it."
draft = true
+++

{% set r = config.extra.release %}{% set files = r.files ~ "/v" ~ r.version %}{% set deb = "licketysync_" ~ r.version ~ "-1_amd64.deb" %}{% set rpm = "licketysync-" ~ r.version ~ "-1.x86_64.rpm" %}
{{ <test_version version={r.version} /> }}

## Which file you need

{% <table_box label="Which file each system needs"> %}

| Your computer runs | Get |
| --- | --- |
| Ubuntu 22.04 or later, Debian 12 or later, or a system built on them, such as Linux Mint | [the .deb]({{ files }}/{{ deb }}) |
| Fedora, or version 9 or later of Red Hat Enterprise Linux, AlmaLinux or Rocky Linux | [the .rpm, with our key](#fedora-red-hat-and-the-like) |
| Raspberry Pi OS | [the Raspberry Pi page](@/installing-on-a-raspberry-pi.md) |
| Any other Linux | [the one-file program](#any-other-linux) |

{% </table_box> %}

These are for PCs with a 64-bit Intel or AMD processor, as nearly all have. For
a computer with an ARM processor, take the file with `arm64` or `aarch64` in its
name from [the list of all files](https://github.com/LicketySync/core/releases/tag/v{{ r.version }}).

## Ubuntu, Debian and the like

**The easy way:** download [the .deb]({{ files }}/{{ deb }}), open it and choose
*Install*.

Ubuntu calls every program from outside its own store "potentially unsafe".
That's expected for the file you got through licketysync.com. If you got it
anywhere else, stop here.

**In a terminal,** or if opening the file does nothing:

```bash
wget {{ files }}/{{ deb }}
sudo apt install ./{{ deb }}
```

To make sure first that the file is ours, [check your
download](#check-your-download).

## Fedora, Red Hat and the like

These systems can check a package against its maker's key, so ours comes first.
In a terminal, get the key and look at it:

```bash
curl -fLO https://github.com/LicketySync/core/raw/v{{ r.version }}/packaging/release-keys/licketysync.asc
gpg --show-keys --fingerprint licketysync.asc
```

It has to show exactly this fingerprint, a short number that stands for the
key. If it shows another one, stop here. ([Check your
download](#check-your-download) says how to check the fingerprint itself.)

```
{{ r.openpgp_fingerprint }}
```

Then tell your system to trust the key, and install LicketySync:

```bash
sudo rpm --import licketysync.asc
sudo dnf install --setopt=localpkg_gpgcheck=1 {{ files }}/{{ rpm }}
```

Keep the `--setopt` part: without it, dnf doesn't check a package that you name
by its address or as a file, and says nothing about it.

The first time dnf looks for updates afterwards, it asks whether to import three
keys: "LicketySync releases", "LicketySync repository" and a spare. They came
inside the package you just checked, as files in `/etc/pki/rpm-gpg/`, so answer
yes.

## Open it

Choose **LicketySync** in your apps, or type this in a terminal:

```bash
licketysync open
```

It opens as a page in your web browser, but it runs on your own computer. Setup
asks how your devices may find each other, and whether LicketySync shall start
when you sign in; [Setting up](@/setting-up.md) explains each choice. Until you
answer, nothing connects.

If your other devices don't find this one, a firewall may be in the way, a
program that blocks connections from other devices: `licketysync doctor` looks
for one and shows the command that lets them in.

## Updates

New versions come with your system's other updates. The package tells apt or dnf
to look at `{{ r.updates }}` too, and both take only what our key has signed, and
only LicketySync, from there. LicketySync itself never looks for updates.
Whenever your system looks, GitHub, which hosts that address, sees your internet
address.

After an update LicketySync restarts by itself once nobody is using its page. If
you unlock it with a passphrase, you choose when: run `licketysync restart`, then
`licketysync unlock`.

{% <more summary="Switching these updates off"> %}

Change one line, and it stays that way through later versions:

- Ubuntu, Debian and the like: in `/etc/apt/sources.list.d/licketysync.sources`,
  `Enabled: yes` to `Enabled: no`;
- Fedora, Red Hat and the like: in `/etc/yum.repos.d/licketysync.repo`,
  `enabled=1` to `enabled=0`.

From then on, look here for new versions yourself: nothing else tells you about
one that fixes a security problem.

{% </more> %}

## Remove it

Removing LicketySync keeps your files, and it keeps your keys and settings in
your home folder in case you come back.

1. **Only if you want the keys gone too,** such as before you give the computer
   away, run `licketysync forget-this-computer` first. It says what it will erase
   and asks before it does. If this computer has the only write key of a folder,
   keep a copy of the key: without one, nobody can change that folder again.
   Backups, and the disk itself, can still hold the erased keys and your files,
   so erase the whole disk too before the computer goes to someone else.
2. **If you opened a firewall for it,** close it again: `sudo ufw delete allow
   LicketySync`, or with firewalld the command that `licketysync doctor` showed,
   with each `--add-` changed to `--remove-`. Leave out `mdns` there if
   something else needs it, such as finding a printer.
3. **Remove the program:** `sudo apt remove licketysync` or `sudo dnf remove
   licketysync`.
4. **On Fedora, Red Hat and the like,** your system goes on trusting our key
   until you remove it. This lists the keys it trusts:
   `rpm -q gpg-pubkey --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SUMMARY}\n'`. Run
   `sudo rpm --erase` with the first word of the line that says LicketySync.

Each synced folder keeps its hidden `.licketysync` folder, with the archive of
older files. Delete it by hand if you don't need them.

## Check your download

This finds a `.deb` or an archive that was swapped or damaged on its way to you.
(For the `.rpm`, the key and the command above do that.) Without it, you trust GitHub and our
account there for this first download; every update after it is checked with the
keys that it brought.

It needs [minisign](https://jedisct1.github.io/minisign/): `sudo apt install
minisign` or, on Fedora, `sudo dnf install minisign`. Ubuntu 22.04 and Red Hat
don't come with it, so get it from its own site there. In the directory with
your download:

```bash
wget {{ files }}/SHA256SUMS {{ files }}/SHA256SUMS.minisig
minisign -Vm SHA256SUMS -P {{ r.minisign_key }}
sha256sum --check --ignore-missing SHA256SUMS
```

The second command has to say "Signature and comment signature verified", with
version {{ r.version }} in the comment below it, and the third "OK" beside your
file's name.

This is only as good as the key in the second command. Our keys are published in
a second place too, which someone who took over our GitHub account couldn't
change. This lists them, and the key above has to be among them, as does the
fingerprint for the `.rpm`. (`dig` is in the package `dnsutils`, or `bind-utils`
on Fedora, Red Hat and the like.)

```bash
dig +short TXT release-keys.licketysync.com
```

## Any other Linux

[This archive]({{ files }}/licketysync-x86_64-unknown-linux-musl.tar.gz) has
LicketySync as one file that needs nothing else, for 64-bit PCs. Unpack it, put
the program where you keep your own and open it:

```bash
tar -xzf licketysync-x86_64-unknown-linux-musl.tar.gz
install -D licketysync/licketysync ~/.local/bin/licketysync
~/.local/bin/licketysync open
```

It gets no updates by itself, so look here for new versions now and then. It
adds nothing to your list of apps, and it can't ask for your computer's password
before it shows a write key; it asks for a passphrase of its own instead.
