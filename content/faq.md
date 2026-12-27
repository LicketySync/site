+++
title = "Questions and answers"
description = "Quick answers to the questions people ask most, each with a link to the details."
+++

Short answers first. Each one links to the page with the whole story.

## The basics

### What is LicketySync?

It keeps a folder the same on all your devices, and with the people you
choose. Your devices sync with each other, so there's no account and no
company cloud. More in [How it works](@/how-it-works.md).

### Can I download it yet?

{% if config.extra.release.version %}Yes, as an early test version for [Linux](@/installing-on-linux.md) and the
[Raspberry Pi](@/installing-on-a-raspberry-pi.md), for folders you have backed
up. We won't promise dates for the rest.{% else %}Not yet. The design is written down and tested on many simulated devices, and
syncing between computers on one network is being built. Early test
versions may come out before version 1.0, for folders you have backed up. We
won't promise dates.{% endif %}
[What's ready and what's next](@/whats-next.md) shows the order we have
in mind.

### Is there a cloud, or a server?

There's no server you didn't turn on, and no company holds your files. The
public trackers, which setup will suggest turning on, are other people's
computers, and none of them can open your files. See [How it
works](@/how-it-works.md#device-to-device).

### Can I use it in a web browser?

You'll open LicketySync's own page in your browser, on the computer it runs on.
A version that runs in a browser with nothing installed isn't planned for 1.0;
it may come later.

### Do I need an account?

No. There's nothing to sign up for. Holding one of a folder's keys is what lets
a device in. See
[How it works](@/how-it-works.md#a-folder-its-keys-and-your-devices).

### Is it open source?

Yes, under the Mozilla Public License 2.0. The code and the design
specifications are on [GitHub](https://github.com/LicketySync), and
[For IT and privacy reviewers](@/for-reviewers.md#the-specifications) points
to the details.

## Sharing

### How will I share a folder?

You'll give someone one of the folder's keys, as a link or a file, and in the
apps as a QR code. The key you pick decides what they can do: change
everything, see everything or keep an encrypted copy they can't open. See
[Sharing](@/sharing.md#three-keys-three-kinds-of-access).

### Is it safe to send a key by email or chat?

Not really. Whoever has a key has the access, so a key sent where others can
read it is as good as public. Hand it over in person (by QR code, once the apps
arrive), or over a channel you already trust. See
[Sending a key safely](@/sharing.md#sending-a-key-safely).

### Can I take back a key?

No. A key works for as long as the folder exists, and whoever has one can pass
it on. To remove someone, everyone who stays moves to a new folder with new
keys. The person removed keeps the old folder, its key and every file they
already had, and any device still on the old folder keeps syncing with them.
See [Removing someone](@/sharing.md#removing-someone).

### Can I share with people I've never met?

Yes: anyone with the folder's key can join, and once public trackers arrive,
their devices can look up yours if both have them on. Finding isn't always
reaching, though, and they'll see what any holder of that key sees: which
device changed each file and when, to the microsecond; your devices' names and
network IDs; and which files each device keeps. They can pass the key on, for
good. See [Sharing more widely](@/sharing.md#sharing-more-widely) and
[Use public trackers?](@/setting-up.md#use-public-trackers)

## Your files

### What happens if two of us edit the same file?

Both versions are kept: one as the file, and the other as a
[conflict copy](@/glossary.md#conflict-copy) beside it. Nothing is merged and
nothing is lost, and you delete the copy once you've sorted it out. See
[Conflicts and the archive](@/conflicts-and-the-archive.md).

### I deleted a file by mistake. Can I get it back?

Usually, yes. When a deletion reaches your other devices, each one moves its
copy into its [archive](@/conflicts-and-the-archive.md#the-archive-keeps-what-was-replaced),
where it waits 30 days unless you change it. So a file you delete on your
laptop can still be found on your other devices. If they all have
[their archive off](@/conflicts-and-the-archive.md#if-you-turn-the-archive-off),
it's gone for good.

### Can I keep some files from syncing?

Yes: list them in an ignore file, `.syncignore`, one pattern per line (the
rules are the same as git's `.gitignore`). Your device will also have a list of its own. See
[Choosing what syncs](@/choosing-what-syncs.md).

### Can a deleted file come back?

Sometimes, yes. Devices forget old deletions a year or more after they arrive. After that, a device
that kept an old copy, one that was away all that time say, can bring the file
back. It never costs you a file. See
[Deleted files can come back](@/risks.md#deleted-files-can-come-back).

### Who can see my files?

Only devices that hold the folder's write key or read key. A
[storage device](@/glossary.md#storage-device), with only the sealed key, keeps
an encrypted copy it can't open, though it sees the folder's shape: how many
files, roughly how big, and when and from which device they change. See
[Who sees what](@/privacy.md#who-sees-what).

### Can anyone tell what I'm sharing?

Nobody can read your files or their names without a write or read key, but some
things show. Anyone watching the network sees which addresses talk, when and
how much; with local network discovery on, people there can see that your
device runs LicketySync; and, with the local network or public trackers on,
anyone who has had or seen one of a folder's keys can tell where it's offered.
If the person running a storage device has a copy of a file, they can often tell
from its size whether it's in the folder, and can be sure if they can get their
copy into the folder too. See [Who sees what](@/privacy.md#who-sees-what).

## Devices and networks

### What if I lose a device, or it's stolen?

Whoever has it can read whatever files are on it and, if they get past the
protection on its keys, use those keys for as long as the folders exist. For
each folder it held, the people who stay move to a new folder with new keys,
as they would to remove a person. See
[Removing someone](@/sharing.md#removing-someone) and
[A key is access, for good](@/risks.md#a-key-is-access-for-good).

### Will it work on my phone?

Not yet: the apps for computers and phones come later. In version 1.0 a phone
keeps every file of the folders you put on it. See
[Features](@/features.md#apps).

### Will my company's network block it?

It might. LicketySync connects device to device, and some networks don't
allow that. If your workplace has rules about tools like this,
[For IT and privacy reviewers](@/for-reviewers.md) is written for the people
who check them.

### What if something goes wrong on my computer?

LicketySync will keep syncing what it can, tell you once in plain words, try
again by itself and show you the fix, with a page on this site for each
problem. It never changes your system's settings by itself. See
[When something goes wrong](@/when-something-goes-wrong.md).

### What's "hole punching"?

A trick that lets two devices behind home routers reach each other directly:
both work out the same moment and knock at once, and most routers take the
other's knock for a reply. The first time can take a quarter of an hour or
more, and with some routers it never works. See [Hole
punching](@/finding-each-other.md#hole-punching) and [the
setting](@/setting-up.md#use-hole-punching).

### Does it phone home?

No. The programs you install have no server of their own to call, no telemetry
(reports about how you use it) and no update checks. They reach out only to
other devices, and to the public trackers if your settings allow them. See
[Setting up](@/setting-up.md#what-stays-the-same-whatever-you-choose).

### What do all these words mean?

The [Glossary](@/glossary.md) explains each one in a sentence or two.
