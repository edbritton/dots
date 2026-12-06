# Network (Folio plugin)

Adds a **Network** section to Folio's sidebar. The sidebar shows advertised
servers and any shares that are currently mounted. Clicking a server opens the
**Network** view, which lists available shares for mounting/ejecting.

## Two plugins

- `network-shares` is the sidebar plugin. Its poll emits:
  - advertised/saved servers (open the view-only plugin);
  - currently mounted network shares (open the mounted folder).
- `network-shares-list` is view-only. It has no sidebar section and lists every
  share the plugin can find.

The split exists because Folio gives a plugin one item list for both its
sidebar section and its view. The sidebar list and the "all shares" view have
to differ.

## Sources

- **Servers** come from:
  - SMB servers advertised on the LAN via Avahi (`avahi-browse _smb._tcp`)
  - `~/.config/gtk-3.0/bookmarks` and `~/.config/folio/network-shares.list`
  - active GVfs network mounts
- **Shares** come from:
  - active GVfs mounts (`gio mount -l`)
  - shares the server lists (`gio list smb://host/`)
  - saved bookmarks

Short names are shown in the sidebar; full addresses are in the details
column. A password request is shown in the window when a share needs one.

## Mounting and ejecting

Open a server from the sidebar to see its shares in the **Network** view.

- Clicking **Open** on a disconnected share mounts it through GVfs.
- Clicking **Open** on a connected share ejects it (`gio mount -u <url>`).

Folio re-polls after the command finishes, so the share's connected state and
sidebar row update. If the unmount fails (for example, a file is still open on
the share), Folio shows the error in the status bar.

## Optional added-server list

`~/.config/folio/network-shares.list`, one entry per line:

```
smb://server/share
smb://server/share My Label
My Label = smb://server/share
smb://server/
```

## Recovery: a server that will not mount

If a bare SMB root was mounted earlier, GVfs can keep an invisible mount that
makes retries say "already mounted". Clear it (drops SMB mounts; GVfs brings
itself back):

```sh
pkill -f gvfsd-smb
```

Then reopen Folio and mount the share again.

## Requirements

- `gio` / GVfs (with the SMB backend for `smb://`)
- `python3`
- optional: `avahi-browse` for LAN discovery

## Test

```sh
cd ~/.local/share/folio/plugins/network-shares
FOLIO_PLUGIN_DIR=$PWD FOLIO_LANGUAGE=en ./shares | jq .
FOLIO_PLUGIN_DIR=$PWD FOLIO_LANGUAGE=en ./shares --view | jq .
FOLIO_PLUGIN_DIR=$PWD FOLIO_LANGUAGE=en ./shares --eject 'smb://host/share/'
```
