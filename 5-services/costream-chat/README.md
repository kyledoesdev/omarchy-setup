# costream-chat

Co-streaming helper for Spacelamp6 (Twitch primary, YouTube second). Set up 2026-11-16.

Runs as a systemd user service (`costream-chat.service`) on http://127.0.0.1:7474.

## What it does

- Reads Twitch chat (anonymous, read-only) and YouTube live chat (no login) and merges them.
- `/overlay` is the OBS browser source "Chat (Twitch + YouTube)" in the Browser Sources group. Each line has a Twitch or YouTube icon. Each line fades after 1 minute, and older lines are dimmer than the newest few (`?fade=30` changes that, `?fade=0` keeps lines up). `?platforms=twitch` makes it Twitch-only.
- The Twitch chat window in Streaming mode (Super+3) shows YouTube messages too, through the `custom-live-stream-chat` Brave extension in `~/Projects/custom-live-stream-chat`. It reads `/events` from here, and its "Open YouTube chat" button uses `POST /api/open-youtube-chat` to open YouTube Studio's chat in its own window.
- `/youtube-studio-chat` is the older waiting page that turns into YouTube Studio's popout chat once the stream is live. Streaming mode no longer opens it.
- `/youtube-activity` is the YouTube activity panel under the Twitch activity feed. `/youtube-chat` is the older read-only YouTube chat panel; its "Mod tools" button opens YouTube's popout chat for the current stream.
- `/chat` shows both chats mixed in one window, if you ever want that instead.
- Watches OBS through obs-websocket. When the Twitch stream starts, it starts every output in the Aitum Multistream dock (YouTube) that has a stream key and is switched on. One without a key is skipped with a "Streaming to Twitch only" notification. When Twitch stops, it stops them.
- The page at http://127.0.0.1:7474 shows status and has a "Send test messages" button.

## Files

- `server.js`, `public/`, `config.json` (port, channels, which Aitum outputs auto-start)
- `tools/apply-obs-setup.py` is the one-time OBS setup (obs-websocket on, YouTube output, overlay source). Run it with OBS closed. It's safe to run again.
- YouTube Super Chat/member history: `~/.local/state/costream-chat/youtube-activity.json`

## Commands

    systemctl --user restart costream-chat
    journalctl --user -u costream-chat -f

## Backups from before this setup

- OBS: `~/.var/app/com.obsproject.Studio/config/obs-studio-backup-before-costream-*.tar.gz` (extract over `~/.var/app/com.obsproject.Studio/config/` with OBS closed)
- Layout: `~/.local/bin/workspace-mode.bak-before-costream`
- Keybindings (unchanged, backed up anyway): `~/.config/hypr/bindings.lua.bak-before-costream`
