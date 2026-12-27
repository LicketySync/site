+++
title = "Setting up"
description = "What setup will suggest, and for each choice what it gives you, what it costs and what it shows, and to whom."
+++

{{ <illustration src="setting-up-switches.svg" alt="A laptop showing three switches, two on and one off, and beside it a folder with the same three switches, all on: the folder starts from the device’s settings and changes one." width={360} height={200} /> }}

{% if config.extra.release.version %}LicketySync is still being built, and [test versions](@/installing-on-linux.md) ask
only about what they can do. Here's what{% else %}There's nothing to set up yet: LicketySync is still being built. Here's what{% endif %}
setup will suggest about how your devices find and reach each other, and what
each setting means. Say yes to one question, and setup is done,
lickety-split.

## How setup will ask

Setup will ask once, and suggest the recommended settings:

- finding devices on your local network;
- asking your router to open a port (a numbered door that lets other devices
  reach yours);
- public trackers, only to look things up and announce your device;
- direct connections, with hole punching, which gets two devices behind home
  routers through to each other.

Say yes, and they'll be on. Say no, and setup will show you the settings, each
at its default (on for the recommended settings, off for the rest), so you can
pick each one yourself; nothing is on until you confirm them. Either way,
you'll be able to turn any of them off before a folder starts to sync. The
recommended settings will never turn on [Help run the public
trackers](#help-run-the-public-trackers). And until you answer, nothing is on:
LicketySync contacts nothing you didn't turn on.

## What stays the same, whatever you choose

- Your files go only to devices that hold one of the folder's keys.
- Every connection is encrypted, and so are your files and their names, before
  they leave your device.
- No computer that lacks a key can open your files or read their names.
- The programs you install have no server of their own to call: no account, no
  telemetry (reports about how you use it), no update checks.

## Your device's settings, and each folder's

Your answers will become your device's settings. Each new folder starts from
them, and you'll be able to change most of them for one folder, as you make or
join it or later: public trackers on for photos you're giving away, say, and
off for everything else. A setting you leave alone keeps following your
device's. A folder syncs only over the connections its own settings allow, and
your other folders carry on.

A few more settings belong to the whole device only: asking your router to open
a port, [helping run the public trackers](#help-run-the-public-trackers) and
accepting [secure web-style
connections](@/finding-each-other.md#when-nothing-gets-through).

## Find devices on your local network?

{{ <illustration src="setting-up-local-network.svg" alt="" width={120} height={96} /> }}

Devices on the same home or office network find each other by themselves, with
no internet needed.

- {{ <lead_in text="What you get:" /> }} devices on one network find each other
  without anyone typing anything in.
- {{ <lead_in text="What it costs and shows:" /> }} anyone on that network, a
  café's say, can see that your device runs LicketySync and roughly how many
  folders it offers (in steps). Anyone who has had or seen one of a folder's keys can tell that
  the folder is there, and which devices on the network hold it. Anyone else
  there can still tell which devices share a folder, without learning which.
- {{ <lead_in text="The setting:" /> }} in the recommended settings. Each folder
  can change it.
- {{ <lead_in text="When:" /> }} being built now, with syncing on a local
  network.

{% <more summary="What the local network sees, in full"> %}

While it's on, anyone on the same network can see your device's address and the
port it listens on. Its announcements are scrambled afresh each time, with one
scrambled code for each folder, so on their own they name neither your folders
nor your device. Anyone who knows a folder can recognise its code; anyone your
device has connected to before can recognise your device; and anyone on the
network can replay an announcement and see which devices answer, and so that
each holds a folder it named, without learning which folder it is.

{% </more> %}

More on [How devices find each other](@/finding-each-other.md#on-your-local-network).

## Connect directly across the internet?

{{ <illustration src="setting-up-direct.svg" alt="" width={120} height={96} /> }}

Direct connections let your devices reach each other straight across the
internet, with nothing in the middle. [Hole punching](#use-hole-punching) is
how two devices behind home routers get through.

- {{ <lead_in text="What you get:" /> }} a straight line between your devices,
  with nobody in between carrying your data.
- {{ <lead_in text="What it costs and shows:" /> }} any device that reaches
  yours, even one with no key, learns your address and your device's network
  ID, which stays the same across networks and folders. It can tell roughly how
  many folders your device holds, but not which. Your internet provider, or
  anyone else watching in between, sees which addresses talk, when and how
  much, but not what they say.
- {{ <lead_in text="The setting:" /> }} in the recommended settings, with hole
  punching. Each folder can change it, and hole punching works for a folder
  only while this is on.
- {{ <lead_in text="When:" /> }} next, with hole punching.

{% <more summary="What a device that connects to yours learns"> %}

Before any folder opens, a device that connects to yours learns your network ID
and your device ID, your device's public key, what your copy of LicketySync
supports and its limits, and, from how long a check takes, roughly how many
folders it holds. It learns your device's name only once the two of you open a
folder together, and which folders you hold only if it holds a key to one of
them.

{% </more> %}

## Ask your router to open a port?

{{ <illustration src="setting-up-router-port.svg" alt="" width={120} height={96} /> }}

Your device can ask your home router to open one port for it, a numbered door
that lets other devices reach yours, for a limited time, and close it again
when LicketySync stops.

- {{ <lead_in text="What you get:" /> }} other devices can reach yours directly
  more often, so you'll need hole punching less.
- {{ <lead_in text="What it costs and shows:" /> }} while the port is open,
  anyone on the internet can reach it and learn that your device runs
  LicketySync, and what any device that reaches yours learns
  ([Connect directly across the internet?](#connect-directly-across-the-internet)).
  Never your files, without a key.
- {{ <lead_in text="The setting:" /> }} in the recommended settings. It belongs
  to the whole device, not to one folder.
- {{ <lead_in text="When:" /> }} next, with hole punching.

More on [How devices find each other](@/finding-each-other.md#your-router-may-open-a-door).

## Use hole punching?

{{ <illustration src="setting-up-hole-punch.svg" alt="" width={120} height={96} /> }}

Hole punching lets two devices behind home routers reach each other directly.
They look up each other's address in the public trackers, both work out the
same moment to call, and most routers take the other's call for a reply. Apart
from that lookup, no other computer is involved.

- {{ <lead_in text="What you get:" /> }} a direct connection where neither side
  has an open port. The first meeting can take a quarter of an hour or more. It
  works with many home routers, not all.
- {{ <lead_in text="What it costs and shows:" /> }} anyone who has ever had or
  seen one of the folder's keys can look up your device's address, see roughly
  when it's online, and make it send a few tiny bursts of traffic to public
  addresses they pick; LicketySync limits how many. Without a key, nobody gets
  into a folder.
- {{ <lead_in text="The setting:" /> }} in the recommended settings. Each
  folder can change it, and it works for a folder only while direct connections
  and [public trackers](#use-public-trackers) are on for it too.
- {{ <lead_in text="When:" /> }} next.

More on [How devices find each other](@/finding-each-other.md#hole-punching).

## Use public trackers?

{{ <illustration src="setting-up-trackers.svg" alt="" width={120} height={96} /> }}

Public trackers (the DHT) are a public directory spread across many strangers'
computers, not a server anyone runs. With them on at both ends, devices that
hold a folder's key can look up each other's addresses anywhere.

- {{ <lead_in text="What you get:" /> }} your devices, and the people you share
  with, can find each other from anywhere. Without public trackers, you'll sync
  only with devices on your network, ones found through the devices you already
  sync with and ones you enter yourself. Finding an address isn't always
  reaching it, though: a device behind a home router may stay out of reach.
- {{ <lead_in text="What it costs and shows:" /> }} anyone who has ever had or
  seen one of the folder's keys can look up, every day, the internet addresses
  of the devices that offer it. People with no key can't tell which folder an
  address offers, but anyone reading the directory sees your device's address,
  and can tell that its entries on different days come from the same device.
- {{ <lead_in text="The setting:" /> }} in the recommended settings, only to
  look things up and announce your device. Each folder can change it.
- {{ <lead_in text="When:" /> }} next.

{% <more summary="What else the directory shows"> %}

Each entry is filed under a code that changes every day and doesn't name the
folder. Entries on different days give away the same device by an address that
doesn't change, by the key that signs the entry or by the lasting ID your
device uses in the directory. Your device only looks things up and announces
itself, unless you also turn on
[Help run the public trackers](#help-run-the-public-trackers), which the
recommended settings never do.

{% </more> %}

More on [How devices find each other](@/finding-each-other.md#through-public-trackers-the-dht).

## Help run the public trackers?

Your device answers other devices' lookups in the directory, within limits on
how much each one can ask, so strangers' devices will contact it; without this,
it only asks. It belongs to the whole device, the recommended settings never
turn it on, and it comes next.

## Changing your mind

You'll be able to change any of these later for your whole device, and most of
them for one folder. A reset button will put every setting back to its default:
the recommended settings for your device, and your device's settings for each
folder. You'll be able to see first whether each default is on or off.

Later versions will ask before they turn on more. If one adds a setting, or
changes a recommended setting so that it allows more, that setting is off until
you answer; a change that allows less applies at once, and the release will
say so. A setting you've turned on or off yourself stays as you set it.

[How devices find each other](@/finding-each-other.md) has the pictures, and
[Privacy](@/privacy.md#who-sees-what) sums up who sees what.
