+++
title = "Installing on a Raspberry Pi"
description = "Which models work, how to install it, and how to run it on a Pi without a screen."
draft = true
+++

{% set r = config.extra.release %}{% set files = r.files ~ "/v" ~ r.version %}{% set deb = "licketysync_" ~ r.version ~ "-1_" %}
{{ <test_version version={r.version} /> }}

A Raspberry Pi that is always on makes a fine meeting point: your other devices
sync with it whenever they wake up.

## Will it run on yours?

- **Yes:** Raspberry Pi 2, 3, 4 and 5, the 400 and 500 and the Zero 2 W, with
  Raspberry Pi OS 12 (Bookworm) or later.
- **No:** the first Raspberry Pi, the Zero and the Zero W. Their processor is too
  old, and the package refuses to install there.

We've tried it on a Raspberry Pi 500 with the 64-bit system. The others should
work, but we haven't run it on one yet.

## Install it

Open a terminal on the Pi, or connect to it with SSH, which gives you its
terminal on another computer. Ask which kind of system it has:

```bash
dpkg --print-architecture
```

If it says `arm64`:

```bash
wget {{ files }}/{{ deb }}arm64.deb
sudo apt install ./{{ deb }}arm64.deb
```

If it says `armhf`:

```bash
wget {{ files }}/{{ deb }}armhf.deb
sudo apt install ./{{ deb }}armhf.deb
```

To make sure first that the file is ours, [check your
download](@/installing-on-linux.md#check-your-download).

If your Pi has a screen, choose **LicketySync** in its menu now, and you're done
here. [Setting up](@/setting-up.md) is next.

## A Pi without a screen

Connect to the Pi with SSH as the user whose files it will keep, and type these
one after the other:

```bash
licketysync open --no-browser
licketysync setup
licketysync key passphrase
loginctl enable-linger
```

1. The first starts LicketySync. It also prints a link, which works only in a
   browser on the Pi itself, so leave it be.
2. The second asks how your devices may find each other, and whether to start
   LicketySync when you sign in. Say yes to that. [Setting up](@/setting-up.md)
   explains each choice.
3. The third asks you to choose a passphrase, which protects your folders' keys
   on the Pi's card.
4. The last keeps LicketySync running when you sign out, and starts it with the
   Pi.

Then add a folder that you share from another device. You'll be asked for its
key:

```bash
licketysync join ~/Photos --create
```

`licketysync status` shows how things stand, and `licketysync help` lists the
other commands.

**After the Pi restarts,** a power cut included, nothing syncs until you connect
to it and unlock your keys:

```bash
licketysync unlock
```

## Updates, and removing it

Both work as on any other Linux: new versions come with the Pi's own updates
(`sudo apt update`, then `sudo apt upgrade`). See
[Updates](@/installing-on-linux.md#updates) and [Remove
it](@/installing-on-linux.md#remove-it).

If you set a passphrase, run `licketysync restart` and then `licketysync unlock`
after an update, or the old version keeps running. If you remove LicketySync, `loginctl disable-linger`
undoes the last of the four commands above.
