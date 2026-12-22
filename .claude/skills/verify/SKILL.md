---
name: verify
description: See a RallyPal change working by running the watch app and the phone page in the simulator and looking at the pictures. Use before committing a change to what the app does or shows.
---

`scripts/check.sh` says whether something broke. This is for seeing that the change does what was asked. It needs no watch, account or screen, and all data is made up.

1. Once per clone, from the repo root: `bash scripts/check.sh --setup`.

2. **Watch.** From the repo root, on the round 480 px watch and on the smallest one, in English and German (about 20 seconds):

   ```
   node .dev/tools/sim/run.mjs /tmp/verify trex3pro sq320x380 en de && python3 .dev/tools/sim/render.py /tmp/verify
   ```

   Open `trex3pro.png` and `sq320x380.png` and look at the screens you changed: matches in the six sports, the summary, history and settings. `-lists` shows the scrolling lists in full. The sheets are tall, so crop to the part you need. If the walk-through doesn't reach your change, add the steps and a `w.shot('...')` to `run.mjs`, so later changes are checked there too.

3. **Phone page.** From the repo root, with sample matches; the tab is `setups`, `history`, `stats` or `settings`:

   ```
   node .dev/tools/sim/phone.mjs /tmp/verify/phone.png --tab=history --sample --lang=en
   ```

4. **Try what should fail**, not only the way it is meant to be used: undo after the last point, leaving in the middle of a match, a match ended by hand, the phone out of reach. The tests in `.dev/test/` have a fake phone and network for this.

5. Report what you ran, attach the picture of the changed screen, and list what still has to be tried on the watch or phone: vibration, keys, heart rate, the screen turning off, a real payment, a real Strava upload.
