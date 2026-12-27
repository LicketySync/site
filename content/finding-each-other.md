+++
title = "How devices find each other"
description = "Your local network, public trackers and hole punching: how your devices find each other and connect, explained simply."
+++

Before two devices can sync, they have to find each other and get a connection
through. There are a few ways, from the plain (you're both on the same Wi-Fi)
to the clever (hole punching), and each one shows a little to someone. Nothing
is on until you've answered setup ([what it will
suggest](#what-setup-will-suggest)). {% if config.extra.release.version %}Early test versions use the local network;
public trackers and hole punching come next.{% else %}None of this ships yet: the local network
is being built now, and public trackers and hole punching come next.{% endif %}

## Whatever the way

- **No key, no folder.** A device has to prove it holds one of the folder's
  keys before it gets anything of the folder, and the proof never gives the key
  away.
- **Every connection is encrypted**, on your home network as much as over
  the internet.
- **The network in between sees the traffic, not what's in it.** Your
  internet provider or a café's Wi-Fi can see which addresses talk, when and
  how much, and the sizes of what they send, which roughly give away the
  sizes of your files.
- **Anyone who connects learns a little, even with no key:** your device's
  network ID, which stays the same wherever it goes, so they can recognise it
  again, and roughly how many folders it holds. Without a folder in common,
  not its name, and not which folders.
- **A few connections could be read years from now.** The fallback for networks
  that block everything else, off unless you turn it on, uses encryption a
  future quantum computer could break. A recording of one could then show what
  a storage device sees, though never your files or their names.

{% <more summary="What a connection shows, in full"> %}

- **To anyone who connects**, before any folder opens: the device's network
  ID and its device ID, two lasting IDs; the features and limits it
  supports; and, from how long it takes to turn down a folder it doesn't
  hold, a rough count of the folders it does hold. Its name is sent only once
  a folder opens.
- **To whoever answers when your device calls an address** (one from a faked
  announcement, say): that a LicketySync device called, and from which address.
  Someone who knows the folder can announce it as their own device, and then
  learns your network ID too.
- **To the network in between**: also how each connection is set up, and, on
  a network that only lets web traffic out, the name of the host it calls.
  Padding blurs the sizes of the encrypted pieces, but doesn't hide how many
  there are, the total amount or when changes happen.
- **The quantum exception**: the fallback for locked-down networks uses
  encryption that isn't yet built to resist a quantum computer; a fix is
  planned before it ships. Other connections between computers are built to
  resist one. [Cryptography in brief](@/for-reviewers.md#cryptography-in-brief)
  names the protocols.

{% </more> %}

## On your local network

If you take the recommended settings, or turn it on yourself, devices on the
same
home or office network announce themselves to each other. Each announcement
carries a coded tag for every folder the device offers, scrambled afresh each
time, so only someone who knows the folder can recognise it. A device that
spots a folder of its own connects.

{{ <illustration src="finding-local.svg" alt="A home router with Wi-Fi waves in the middle, and a laptop, a phone and a desktop computer around it, each sending out little ripples as it announces itself." width={440} height={260} /> }}

- **Anyone on the network** sees that your device runs LicketySync, its
  address and roughly how many folders it announces (in steps: 4, 8, 16, 32
  or 64), and can tell the announcements all come from one device.
- **Anyone who knows a folder** (anyone who has ever had or seen one of its
  keys) can confirm the folder is here.
- **Anyone your device has connected to before** can tell it's your device
  announcing.
- **Anyone who records an announcement and plays it back** can see which
  devices answer, and so that each of them holds a folder it named. They can
  tell which folder only if they know it.

LicketySync trusts no network, not even your home one: it treats every
network like a café's.

## Through addresses they already know

Devices that share a folder tell each other where the folder's other devices
are, so meeting one is enough to find the rest. An invite can carry your
device's addresses too, if you add them, and you'll be able to type in an
address yourself. So the devices you share a folder with, and anyone who gets
an invite with your addresses, learn your device's addresses and its network
ID.

## Through public trackers (the DHT)

**Public trackers** are a public directory spread across many strangers'
computers, with no one in charge of it: the Mainline DHT, the same one
BitTorrent uses. Each day, every device that offers a folder posts a coded
tag for it there, with its address, and devices that hold the folder's key
work out the same tag and look it up. The tag changes every day, and only
someone who knows the folder can work it out. Setup will suggest turning
public trackers on, only to look things up and announce your device, never to
help run them for others; until you say yes they're off, and a folder found
this way needs them on at both ends.

{{ <illustration src="finding-trackers.svg" alt="Many small computers in a loose ring, joined by thin lines, passing a little tag card from one to the next." width={440} height={260} /> }}

- **Anyone who has ever had or seen any of the folder's keys** can find,
  every day, the addresses of the devices that offer it, and a read or write
  key also lets them read the folder.
- **Anyone watching the directory** sees the addresses that post, but
  without a key can't tell which folder an address offers. They can tell
  that posts on different days, or for different folders, come from one
  device: its posts are signed with a key that doesn't change and carry a
  lasting ID of its own in the directory, and its address may not change
  either.
- **The computers your device asks** see its address, as with any lookup.

Your device's network ID stays out of the directory. And **finding isn't always
connecting**: a device behind a home router may need hole punching, or stay out
of reach.

## Hole punching

Most home routers let in replies to calls your device made, and nothing
else. That's good for safety, but it means two devices behind two home
routers can't call each other. Hole punching gets them through:

1. **They look each other up.** With public trackers on at both ends, each
   finds the other's address, filed under a tag worked out from the folder's
   key.
2. **They agree on a time without talking.** Both work out the same moments
   from the clock.
3. **Both knock at once.** Each router sees its own device calling out, takes
   the other's knock for the reply and lets it in. Knock knock, and they're
   talking directly.

{{ <illustration src="finding-hole-punch.svg" alt="Two houses, each with a device behind its router. Above them a clock, with a dotted line to each router. Below, a bold direct line runs between the two routers, carrying a folder, with bursts at each router where both devices knock at the same moment." width={600} height={340} /> }}

**The first meeting can take a while**: a quarter of an hour or more. It works
with many home routers, not all, and some pairs never get through. Then you can
open a port on one side, or let [a third device](#when-nothing-gets-through)
carry the changes.

- **Nobody carries your files.** The two devices look each other up in the
  public trackers, whose computers see their addresses; after that they talk
  directly.
- **It needs three settings on** at both ends: direct connections, public
  trackers and hole punching. Setup will suggest them all.
- **Anyone who has ever had or seen any of the folder's keys** can look up your
  device's address, see roughly when it's online, and make it send a few tiny
  bursts of traffic to public addresses they pick. LicketySync limits how many.
- **Without a key to the folder**, nobody gets any of it, as with any
  connection.

Helpers, computers that introduce two devices so they meet sooner, are planned
for after version 1.0.

## When nothing gets through

Sometimes no direct line can be made, when both devices sit behind strict
routers, say. Then a third device of the folder that both can reach carries the
changes: one syncs with it, and later the other does. A computer that's always
on, or a [storage device](@/glossary.md#storage-device) that can't open what it
keeps, does this well. LicketySync uses no stranger's computer for it. Public
relays, which would, are planned for after version 1.0.

Some networks, often at work or in hotels, let through nothing but secure web
traffic. For those, one of your devices at home will be able to accept secure
web-style connections (WebSocket): you turn it on, and have your router pass a
port to it. It's off until you do, and comes later.

## Your router may open a door

Setup will also suggest letting LicketySync ask your home router to open one
port for it, a numbered door that lets other devices reach yours directly, for
a limited time. It's a setting for the whole device. While the port is open,
anyone on the internet can reach it and learn that your device runs
LicketySync, and its network ID. Without a key, that and what any connection
shows is all they get.

## What setup will suggest

Setup will ask once, and suggest the recommended settings: [Setting
up](@/setting-up.md#how-setup-will-ask) lists them, with what each gives, costs
and shows. Say yes, and they'll be on; say no, and it will open the settings,
so you can choose each one. Before you answer, nothing is on. Each folder can
change most of them for itself; asking your router to open a port, helping run
the public trackers and accepting secure web-style connections belong to the
whole device. [Privacy](@/privacy.md#who-sees-what) sums up who sees what.

{% <note> %}
**For the curious.** The threat model's [“What stays
visible”](https://github.com/LicketySync/core/blob/main/spec/threat-model.md#5-what-stays-visible)
says who learns what, and its
[requirements](https://github.com/LicketySync/core/blob/main/spec/threat-model.md#4-requirements)
cover public trackers, hole punching and port mapping, and the fine print is on
[For IT and privacy reviewers](@/for-reviewers.md#the-main-residual-risks). The
protocol's [“The index in plain
words”](https://github.com/LicketySync/core/blob/main/spec/protocol.md#9-the-index-in-plain-words)
explains hole punching near its end.
{% </note> %}
