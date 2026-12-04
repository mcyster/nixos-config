---
name: screenshot
description: Look at the user's most recent screenshot(s). Use when the user says "look at the screenshot", "see the latest screenshot", "check my screen", "what's in this screenshot", or otherwise refers to a screenshot they just took without giving a path.
---

# Latest screenshot

GNOME saves screenshots to `~/Pictures/Screenshots/` as
`Screenshot From YYYY-MM-DD HH-MM-SS.png` (the names contain spaces).

1. Find the newest file(s) by modification time:

   ```sh
   dir="$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")/Screenshots"
   ls -t "$dir"/*.png | head -n 1
   ```

   Change `head -n 1` to `head -n N` when the user says "the last N
   screenshots" or "these screenshots". If they name a time ("the one from this
   morning"), pick the matching file from the full listing instead.

2. Open each file with the Read tool, using the absolute path exactly as
   printed. Read renders the image so you can see it.

3. Mention the filename and timestamp of what you looked at, then do what the
   user asked about it. If the newest screenshot is more than a few hours old,
   or plainly unrelated to the request, say so before acting on it — they may
   not have taken the one they meant yet.
