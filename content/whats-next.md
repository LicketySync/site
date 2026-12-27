+++
title = "What’s ready and what’s next"
description = "Where LicketySync stands today and what comes in what order, in plain words. No promised dates."
+++

{% if config.extra.release.version %}An early test version is out for [Linux](@/installing-on-linux.md) and the
[Raspberry Pi](@/installing-on-a-raspberry-pi.md). LicketySync is still
being{% else %}There's nothing to download yet, so no need to hold your breath. LicketySync is
being{% endif %} built in steps, and each step ends with a check it has to pass before it
counts as done. We build and test on Linux first. The order may change, and we
won't promise dates.

{% if config.extra.release.version %}Early test versions are numbered 0.x. They do
less than version 1.0 will, but we've reviewed and tested what they do.
They're for trying out, on folders you have backed up.{% else %}Early test versions, numbered 0.x, may come out before version 1.0. They'll do
less, but what they do will work, and we'll have reviewed and tested it first.
They'll be for trying out, on folders you have backed up.{% endif %}

{{ <illustration src="whats-next-path.svg" alt="A winding dotted path with flags along it. The first flag is ticked; Zippy, LicketySync’s smiling folder, walks towards the second; more flags lead on to a burst of sparkles at the end." width={560} height={220} /> }}

## Ready today

{% if config.extra.release.version %}The groundwork:{% else %}The groundwork, with nothing for you to run yet:{% endif %}

- the design, written down in detailed specifications, with a threat model
  that says what an attacker could do and what stops them;
- a practice arena where pretend devices lose messages, crash, lose their
  connections and fill their disks, so the sync engine learns to cope;
- the building blocks: the keys, encrypted connections, the list of files each
  device keeps, and safe file handling.

{% if config.extra.release.version %}Early test versions sync folders between Linux computers on one network.{% else %}Nothing syncs on a real disk or network yet.{% endif %}

## Now: syncing on one network

From the command line, between computers on the same home or office network:

- folders and their keys, which you'll be able to export as key strings,
  links and files, and the write key as 24 words;
- [finding devices on your local network](@/finding-each-other.md#on-your-local-network);
- noticing changes on the disk as they happen;
- [conflict copies, the archive and undoing a mass deletion](@/conflicts-and-the-archive.md);
- [ignore files](@/choosing-what-syncs.md#the-ignore-file);
- where each file stands: in sync, on its way or stuck, and why;
- [the setup](@/setting-up.md#how-setup-will-ask) that asks once before
  anything connects;
- [calm handling of problems](@/when-something-goes-wrong.md) on your device,
  and `licketysync doctor`.

Its check: two Linux computers keep a folder in sync through a set of tests
that break things on purpose.

## Next: across the internet

[Public trackers](@/finding-each-other.md#through-public-trackers-the-dht),
[hole punching](@/finding-each-other.md#hole-punching), asking your router to
open a port, invites that can carry your addresses, and [storage
devices](@/sharing.md#three-keys-three-kinds-of-access) that keep a copy they
can't open. The first meeting of two devices behind home routers can take a
quarter of an hour or more. Its check: two home networks sync, and a recording
of every packet shows LicketySync contacted nothing it shouldn't.

## Then: the rest of the toolbox

- [secure web-style
  connections](@/finding-each-other.md#when-nothing-gets-through), for networks
  that let nothing else through;
- more ways to keep old versions, a weekly schedule for when to sync, proxies,
  and a background check that the files on disk are still sound.

## Along the way: the apps

- **For computers**: Linux first, Windows right after, macOS later. On Linux
  it's one program for everything: a page in your web browser, an icon by the
  clock, a text screen for computers without a desktop, and the command line.
  Keys show as QR codes, and there are installers and a copy you can carry on a
  USB stick.
- **For phones**: Android first, then iPhone, both after the toolbox.

## Last: the extras

A small mark on each file that shows whether it's in sync, and packages for
home storage boxes.

Then a careful testing pass by hand, and version 1.0 after it.

## After 1.0

- **Version 1.1:** [choosing what each device
  keeps](@/choosing-what-syncs.md#choosing-what-each-device-keeps), with a way
  to free up space and files that download only when you open them. Until then,
  every device keeps every file of its folders, and phones do too.
- **Version 1.2:** help for devices that can't reach each other. Helpers will
  introduce them, and **public relays**, volunteers' computers, will pass
  encrypted traffic between them.
- **Maybe one day:** a version that runs in your web browser, with nothing
  installed.

{% <note> %}
**For the curious.** The
[changelog](https://github.com/LicketySync/core/blob/main/CHANGELOG.md)
records every change as it lands, and
[Features](@/features.md) says what each feature will do.
{% </note> %}
