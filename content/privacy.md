+++
title = "Privacy"
description = "What stays private, what no peer-to-peer program can hide and what this website collects: nothing of its own."
+++

Your files and their names are private by default: a folder syncs only with
devices that hold one of its keys, every connection is encrypted and there's
no account and no server you didn't turn on. Nothing is turned on before you
answer setup, and the program sends us no telemetry (reports about how you use
it). {% if config.extra.release.version %}This page
is about the design; early test versions don't do all of it yet.{% else %}There's
nothing to download yet, so this page is about the design.{% endif %}

{{ <illustration src="privacy-eyes.svg" alt="Four figures, each with an eye. A
key, eye wide open: people with the read or write key see your files. A storage
box, eye half open: it sees the size and rhythm of your folder, not what’s in
it. A sealed envelope and a magnifying glass, for public trackers and anyone
watching the network, eyes shut to what’s inside, though they see who talks to
whom." width={560} height={200} /> }}

## What stays private

- **Your files and their names.** Contents, names, exact sizes, the dates
  stored with each file and the folder's layout can be read only by devices
  with the read or write key. Storage devices, the network and we can't; of the
  layout, a storage device learns only how many files a deleted folder held.
- **Your keys.** A key leaves your device when you share it, and there's no
  server to send it to. The app will show or export a key only when you ask,
  and the write key only after your system's own check that it's you (or, where
  there's none, a passphrase). Links for joining a folder will point to
  licketysync.app, with the key after the `#`, the part of a link that browsers
  never send to any server; this website never carries one. A key can still be
  taken from a lost or stolen device, or by malware running as you.
- **What you do, from us.** There's no account. The program sends no telemetry,
  analytics, crash reports or update checks; the apps will get updates through
  your package manager or app store.

A few things are private only up to a point:

- If the person running a storage device has a copy of a file, they can often
  tell from its size whether it's in the folder, and nearly always for a very big
  file or a whole collection. They can be sure if they can get their copy into the
  folder too, since the same file looks the same twice.
- Each device keeps its own archive of replaced and deleted files, 30 days
  unless its person changes that. So a file you delete stays in the archives of
  the other devices that had it, at least 30 days after a mass deletion unless
  the archive is off, and storage devices keep its locked pieces as long. When
  someone unlinks a folder, its files and the old versions in its archive stay
  on their disk as ordinary files, until they delete them.
- The people you share a read or write key with see which device made each
  change, and when, to the microsecond.

## What no peer-to-peer program can hide

Your devices talk to each other directly, so some things show. Here is what
each of [the recommended settings](@/setting-up.md#how-setup-will-ask) shows
if you take them.

- **That you use it.** Anyone on your local network can see that your device
  runs LicketySync, and anyone who knows a folder can confirm it's offered
  there. Anyone there, even knowing nothing, can replay an announcement to
  learn which devices answer it, and so that each holds a folder it named, but
  not which.
- **An open port.** While your router keeps a port (a numbered door that lets
  other devices reach yours) open for your device, anyone on the internet can
  reach it and learn that your device runs LicketySync, its network ID and
  roughly how many folders it holds.
- **Your address**, to every device of your folders, to anyone who gets an
  invite that carries it and, with public trackers on, to anyone who has ever
  had or seen a key to one of your folders, with roughly when your device is
  online. [Hole punching](@/finding-each-other.md#hole-punching) also shows it
  at any address such a person makes your device knock on.
- **Who talks to whom**, when and how much, to anyone watching the network.
  File sizes are blurred a little, but nothing hides how much moves, or when.
- **Your device's network ID**, a name for it on the network that stays the
  same, to any device that connects to it, which can then recognise your device
  on any network and in any folder.
- **Where a folder lives**, through public trackers (the DHT: a public
  directory spread across many strangers' computers). Anyone who has ever had
  or seen one of a folder's keys can then find, every day, the addresses of the
  devices that offer it; people with no key can't tell which folder an address
  offers. But anyone can follow one device there, day after day, by its address
  or by the identifiers it publishes with it, which stay the same.

## Who sees what

If you take the recommended settings:

{% <table_box label="Who sees what"> %}

| Who | What they see |
| --- | --- |
| People with the write or read key | Everything in the folder; which device wrote each version, and when; the devices' names and addresses; which files each device keeps. Not which person made a change. |
| A storage device (the sealed key) | How many files there are, roughly how big, when they change and from which device; the devices' names and addresses. Not contents, names or the dates stored with each file; of the layout, only how many files a deleted folder held. |
| Public trackers (the DHT) | The addresses that offer a folder, to anyone who has had or seen one of its keys; to anyone else, one device's announcements day after day, but not which folder. |
| Your local network | That your device runs LicketySync; whether a folder they know is offered there, and, by replaying an announcement, which devices hold it. Not contents, names or keys. |
| Anyone watching the internet | Which addresses talk, when and how much. Not what they say, or which folder. |
| Anyone on the internet, while your router's port is open | That your device runs LicketySync, its network ID and roughly how many folders it holds. Not which folders. |
| A device that connects to yours with no key | Your address and network ID, and roughly how many folders it holds. Not which folders, or your device's name. |
| Us | No telemetry and no account. We run no server for syncing. If you open a join link in a browser, licketysync.app sees your address, but not the key. |

{% </table_box> %}

[Risks](@/risks.md) says how each of these shows up and what you can do about
it, and [For IT and privacy reviewers](@/for-reviewers.md#what-each-party-sees)
has the precise version, with links to the specifications.

## This website

This site is a set of static pages served by GitHub Pages. The pages contain no
JavaScript, set no cookies, include no analytics and load nothing from any
other site: no scripts, fonts, images or style sheets.

GitHub hosts the site. In its
[GitHub Pages documentation](https://docs.github.com/en/pages/getting-started-with-github-pages/what-is-github-pages#data-collection),
GitHub says it logs and stores the IP address of every visitor for security
purposes, whether or not they are signed in to GitHub. What GitHub collects and
how it uses it is set out in GitHub's
[General Privacy Statement](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement).
