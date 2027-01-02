+++
title = "Conflicts and the archive"
description = "What happens when two people change the same file, or one deletes what another changed, and how the archive keeps what was replaced."
+++

LicketySync never merges two versions of a file and never quietly throws one
away. When two changes collide, both are kept. When a change from another
device replaces or deletes a file on yours, the old one goes to the archive.
All of this is being built now, for syncing on one network from the command
line.

## Two edits at once

Edit a file on your laptop while someone edits the same file on their
computer, before the two have synced, and both versions are kept: one stays
as the file, and the other appears beside it as a **conflict copy**, with
“conflict” and a short code in its name.

{{ <illustration src="how-it-works-conflict.svg" alt="Two versions of the same document side by side in a folder, one plain and one with a small tag marking it as the conflict copy." width={360} height={220} /> }}

- **Which one is the file?** The version saved later, going by each file's
  modified time. Every device shows the same one.
- **Two identical versions** show once, and no copy is made.
- **An edit made while a newer version is still arriving** counts as a
  collision too, since you never saw the newer one.

### Sorting it out

Open both, keep what you want in the file and delete the copy. Once someone
saves the file again, every conflict copy of it becomes an ordinary file,
which syncs like any other and stays until someone deletes it.

{% <more summary="When copies pile up"> %}

- A file that many computers write at the same moment, such as a shared log,
  leaves a copy each time two writes overlap: four machines adding to one log
  every hour can leave about 26 000 copies a year. Give each machine its own
  file instead.
- Each version remembers the last 32 devices that wrote the file. A device
  that was away while more than 32 others changed it comes back with a
  conflict copy, even though its version is old.
- A conflict copy whose name can't fit beside a very long path has no place
  on the disk, and stays a conflict until the file is saved again.

{% </more> %}

## An edit beats a delete

Delete a file on one device while it's being changed on another, and the
changed file stays: a delete removes only the version the deleting device
had.

- **Deleting a folder** removes what that device had in it. A file someone
  else saved there, before hearing about the delete, stays.
- **The exception:** a file renamed inside that folder, whose new name hadn't
  reached the deleting device yet, can go with the folder, into the archive.
- **A file and a folder with the same name** show the folder, and the file
  becomes a conflict copy.

## The archive keeps what was replaced

{{ <illustration src="conflicts-archive.svg" alt="A laptop where a new version of a document arrives and takes the old one’s place. The old version drops along a dotted path into an archive box with a small clock on it, where it waits." width={440} height={220} /> }}

When a change from another device replaces or deletes a file on yours, the
old version goes to the folder's **archive** on your device. It keeps files
30 days unless you change that, and you'll be able to turn it off.

- **Each device keeps its own.** A file you delete on your laptop waits in
  the archives of your other devices that had it, since to them it's a change
  from elsewhere.
- **Every device that can read the folder keeps one**, phones included.
- **It isn't a backup** against a lost disk: it sits on the same device, in
  the folder's hidden `.licketysync` folder unless you point it elsewhere,
  and it has a size limit.

The archive limits what's lost, but it can't stop someone with the write key
from deleting on purpose. [Risks](@/risks.md#someone-with-the-write-key-can-delete-everything)
says more.

### If you unlink the folder

[Unlink](@/glossary.md#unlinking) a folder, and it stops syncing on that
device. Its files stay where they are, and what was in its archive, deleted
files included, moves to an ordinary folder next to it, such as “Photos (old
versions)”. From then on that's yours to keep or delete: nothing clears it out
after 30 days.

- **Sharing the folder that both are in?** Move the old versions somewhere
  else first, or they're shared too.
- **Can't be moved?** A whole drive, for one, has nothing next to it. Then
  they stay in the hidden `.licketysync` folder. The next folder you share or
  join there takes them into its archive, and clears them out in time like the
  rest.

### If you turn the archive off

Set the days to 0 and that device keeps nothing more: what other devices
change or delete is gone from it at once. **If every other device has its
archive off, an accidental mass deletion can't be undone**, and nothing asks
you first. So keep it on, above all when your devices are servers nobody sits
at.

## When a lot of files go at once

You deleted the wrong folder. Or a program went wild and scrambled every
photo. LicketySync won't stop to ask, and it passes the changes on like any
others. But when more than a fifth of a folder's files, or more than 1 000, go
or change within an hour, or the folder ends up empty, it will do three things:

- **Keep the old files** for at least 30 days, on every other device that had
  them and has its archive on. A full disk doesn't end that. Storage devices,
  which can't read the files, do the same.
- **Tell you**, once, on each device.
- **Put them back** in one go when you say so, from any device with the write
  key, as soon as a device that kept them is connected. Files changed since
  then are left alone, unless you ask for those too.

If it wasn't you, stop the program that did it, or disconnect that device,
before you put anything back, or it will just do it again.

Three things get past this:

- A file that no other device had yet can't be brought back from one.
- A program that works slowly, under those limits, sets off no notice. Its old
  files wait in the archives for the usual time.
- In a folder of fewer than 10 files, only losing all of them counts.

An unplugged drive isn't a deletion, unless it's one disk of a pool. When the
whole folder goes missing, LicketySync pauses it and deletes nothing.

## When a deleted file comes back

Devices remember a deletion for a year or more after it arrives, and then forget it
together.
After that, a device that kept an old copy, such as one back from a long
time away, can bring the file back, as the file or as a conflict copy beside
a newer one. It's a surprise, never a loss: delete it again.
[Deleted files can come back](@/risks.md#deleted-files-can-come-back) has the
details.

## Fewer surprises

- Let a device catch up before you edit on it, especially after time away.
- Give each computer its own file to write, rather than one they all add to.
- Use a set of files that must change together, such as a git repository or
  a database, on one device at a time
  ([why](@/risks.md#files-that-belong-together-sync-one-by-one)).
- Keep the archive on, on every device.

{% <note> %}
**For the curious.** The protocol's
[“The index in plain words”](https://github.com/LicketySync/core/blob/main/spec/protocol.md#9-the-index-in-plain-words)
walks through conflicts, deletions and conflict copies with examples.
{% </note> %}
