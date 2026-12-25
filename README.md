<div align="center">

# ✳️ Claude Usage Widget

**Android home-screen widgets for your Claude, Codex, Cursor and Antigravity usage — plus a Garmin watch app and two watch faces.**
Keeps your `5H`, `1W` and `1W Fable` percentages (plus reset times) live on your home screen and on your wrist, read from [Orca](https://www.onorca.dev) on your computer.

![status: working](https://img.shields.io/badge/status-working-brightgreen)
![platform: Android 8+](https://img.shields.io/badge/platform-Android%208%2B-3DDC84?logo=android&logoColor=white)
![built with: Kotlin + Glance](https://img.shields.io/badge/built%20with-Kotlin%20%2B%20Glance-7F52FF?logo=kotlin&logoColor=white)

<br />

<img src="docs/promo.png" alt="Claude Usage widget on an Android home screen, with a close-up of the usage bars" width="720" />

<br />

### [![Download APK](https://img.shields.io/badge/⬇%20Download%20APK-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/eugene8080/claude-usage-garmin/releases/latest/download/claude-usage-widget.apk)

Pair once with Orca on your computer; the widgets refresh themselves in the background.

<sub>The button serves the latest tagged release. Every push is also built by CI —
grab `app-debug.apk` from the newest run under
**[Actions](https://github.com/eugene8080/claude-usage-garmin/actions)** to install a
change that hasn't been tagged yet.</sub>

</div>

---

## 📲 Install in 3 steps

1. **[Download the APK](https://github.com/eugene8080/claude-usage-garmin/releases/latest/download/claude-usage-widget.apk)** on your Android phone (tap the button above).
2. **Open the downloaded file** and tap **Install**.
3. The first time, Android asks to **allow installs from this source** (your browser or file app). Tap **Settings → enable “Allow from this source” → back → Install**. If Play Protect shows an *“unsafe app?”* prompt, that warning appears for any app not installed from the Play Store; choose **Install anyway**.

> Why the warnings? The APK is sideloaded rather than shipped through the Play Store, so Android plays it safe. It's the normal two-tap detour for any direct APK.

> **Replacing an existing install?** Android refuses to install over an APK signed with a
> different key. With the signing secrets below configured every build is signed with the
> same key and updates install straight over one another; without them AGP generates a
> per-machine debug key, and since a CI runner is a new machine every run, each build gets
> a different one and every update needs an uninstall first. Uninstalling clears the stored
> pairing, so you pair with Orca again afterwards.

Then continue with first-run setup below.

## 👋 First-run setup

1. **On your computer**, open **Orca → Settings → Mobile → Pair a phone**. Choose **Connection: LAN** and the computer's **Tailscale address** (`100.x.y.z`) so the widgets also work away from home (a Wi-Fi address works only on the same network), then click **Generate QR code**.
2. **On the phone**, open the **Claude Usage** app and tap **Scan QR code** (or copy Orca's pairing link and tap **Paste**). Check the **Orca address**, then tap **Save and test**. It prints your Claude, Codex, Cursor and Antigravity numbers; they should match Orca's status bar.
3. **Let it run in the background — required.** The app opens a *Keep Claude Usage running* prompt (also under **Background settings**); follow both parts. See [Required phone settings](#-required-phone-settings) below.
4. Long-press your home screen → **Widgets** → **Claude Usage**, and drag on any of the four:
   - **Claude usage**, **Codex usage**, **Cursor usage**: one widget per provider. Resize each however you like.
   - **Usage grid**: all four providers at once, at a fixed 2×1.

   Tap any widget to refresh.

Already using the Orca phone app? Pair the widget as a **new** device anyway: it gets its own entry in Orca's device list, so either can be revoked without the other.

## 🔋 Required phone settings

The widget refreshes every 15 minutes and pushes to your Garmin watch **in the background**. Two separate layers of your phone can stop that, and both must allow it:

1. **Android battery optimization → off for Claude Usage.** The prompt's **Allow** button asks for this directly (or *Settings → Apps → Claude Usage → Battery → Unrestricted*).
2. **Your manufacturer's own battery manager → allow background activity**, for **Claude Usage and Garmin Connect** (Garmin Connect carries the Bluetooth messages to the watch). Apps can't read or change this switch, so the prompt opens each app's *App info* page for you:
   - **Oppo / OnePlus / realme (ColorOS):** *App info → Battery usage →* **Allow background activity**. Without it, ColorOS freezes the app about 5 seconds after each background wake — the widget still updates, but the watch send is cut off every time.
   - **Samsung (One UI):** *App info → Battery →* **Unrestricted**, and make sure neither app is in *Sleeping apps* / *Deep sleeping apps*.
   - **Xiaomi / Redmi / POCO (HyperOS/MIUI):** *App info →* **Autostart** on, *Battery saver →* **No restrictions**.

If a watch send is still stopped by the phone later, the prompt comes back and the app's **watch:** line reads *"stopped by the phone before it finished"*.

## 📋 Requirements

- **[Orca](https://www.onorca.dev) running on your computer**, signed in to the providers you want to see (Claude Code, Codex, Cursor, Antigravity) — the widgets show what Orca's status bar shows. The numbers refresh only while Orca is running and reachable.
- The phone able to reach that computer: on the same network, or both on **Tailscale**.
- **Android 8.0 (API 26)** or newer. Built and tested on a Pixel 9 / Android 16 and an Oppo Find N5 (ColorOS).
- **Background activity allowed** for the app — see [Required phone settings](#-required-phone-settings).

---

## ⌚ On your Garmin watch

<sub>Updated: 2026-10-23 · Built and tested on a tactix 8. The only target is the `fenix847mm` Connect IQ profile (fēnix 8 / tactix 8 / quatix 8, 47 and 51 mm AMOLED); the fēnix 8 43 mm, Pro and Solar models are not built.</sub>

Four Connect IQ projects, all under [`garmin/`](garmin/), put the same usage numbers on a fēnix 8 / tactix 8 class watch:

<p align="center">
<img src="docs/watchfaces.png" alt="The Claude Grid and Claude Terminal watch faces on a tactix 8" width="720" />
</p>

| Project | What it is |
| --- | --- |
| [`garmin/watch-app/`](garmin/watch-app/README.md) | **Claude Usage** — a glance showing the `5H` / `1W` / per-model meters with their reset times; open it for **one page per provider: Claude, Codex, Cursor, Antigravity**. Also the **publisher**: it receives the numbers from the phone and republishes them as four watch **complications** that faces can show (Claude's three and Cursor API). |
| [`garmin/feed-app/`](garmin/feed-app/README.md) | **Codex + Cursor** — publishes four more complications: Codex `5H` and `1W`, Cursor plan and Auto. Connect IQ allows four per app, so these need a second one. Opening it shows the Codex and Cursor pages. Optional: install it only if a face should show Codex or Cursor. |
| [`garmin/faces/grid/`](garmin/faces/grid/editor/README.md) | **Claude Grid** — an Iron Grit–style data face: a big stacked time, battery arc, seconds dial and **eight editable data fields** that take *any* complication. |
| [`garmin/faces/terminal/`](garmin/faces/terminal/README.md) | **Claude Terminal** — a CLI-styled face: a prompt line, the time, the date, the three Claude meters as terminal rows with bars, percentages and reset times, and a battery bar. |

Two more folders sit beside them: [`garmin/shared/`](garmin/shared/README.md) holds what the
projects share instead of copying (launcher icons, the VFD mesh tile, the font generator, the
weather code), [`garmin/hko-proxy/`](garmin/hko-proxy/README.md) is the Cloudflare Worker that
serves the faces the Hong Kong Observatory's minute readings, and
[`garmin/CONTRACT.md`](garmin/CONTRACT.md) pins down every value the phone, the watch app and the
faces must agree on — checked in CI by `garmin/tools/check_contract.py`.

**How the numbers get there.** The watch never talks to Claude, Codex or Cursor (Cloudflare and
credential safety both rule it out — see the watch-app README). The phone app pushes the
percentages over Bluetooth to the **Claude Usage** watch app — and, when it is installed, to
**Codex + Cursor** — which publish them as complications on every push and every 5 minutes. A watch
face can't receive phone pushes itself, so both faces **subscribe to those complications** — which
is why the watch app must be installed (and opened once) for the faces to show Claude usage.

Claude Grid's data fields take the Codex and Cursor complications too (hold the face → edit a
field), drawn as a plain number: no `%` and no ring fill, which it keeps for Claude's meters.
Claude Terminal shows only its three Claude rows.

### Claude Usage (the glance)

<p align="center">
<img src="docs/glance.png" alt="The Claude Usage glance on a tactix 8, showing 5H, 1W and 1W Fable meters with their reset times" width="360" />
</p>

- The three meters as a **glance** — a swipe away from any watch face, no app to open — each
  with its progress bar and reset time (a clock time for the 5-hour window, a weekday or
  date for the weekly caps).
- Doubles as the **publisher**: opening it once (after install, or after a sideload) registers
  the background service that republishes the phone's numbers as watch complications every
  ~5 minutes, which is what feeds Claude Grid's and Claude Terminal's meters.
- The version number at the top of the glance confirms which build is on the watch — handy
  since a sideload doesn't show up in Garmin Connect the way a store install does.
- **Open it** (press the glance) for three pages — **Claude**, **Codex** (`5H`, `1W`) and
  **Cursor** (plan, `Auto`, `API`) — each with its bars, reset times and how old the numbers are.
  Swipe or press up/down to turn the page. A window Orca doesn't report is left out, and a
  provider the phone has no numbers for shows *"No Codex data"*.
- **Hold a meter on a face** and its app opens on that provider's page.

### Claude Grid

- **Eight data fields you set on the watch** with Garmin's own face editor (hold the face →
  customise): the Claude meters, heart rate, body battery, weather, steps, sunrise/sunset,
  respiration, VO2 max, training status… Every slot accepts *any* complication, including other
  Connect IQ apps' — e.g. **[QuoteGlance](https://apps.garmin.com/en-US/apps/da6bba83-ce69-47cf-9353-85beba4bbe31)**
  stock quotes (shown as the price, so it fits a corner).
- **Hold a data field to open its app** (Garmin's hold-to-launch): a Claude meter opens Claude
  Usage; a built-in field (weather, heart rate, stress, Body Battery…) opens the watch's own screen
  for it, where the watch offers one. The battery arc opens whatever it gauges, and the date or
  the weekday strip opens the calendar. Holding the time still does what it always did.
- **Humidity, wind and chance of rain** — plus **battery in days** — for any slot (the humidity droplet fills with the reading; the rain umbrella gets more drops the likelier the rain): Garmin's
  editor lists only complications and has none for these, so they're a face setting instead
  (*Data fields* in the face settings on the watch, or in Garmin Connect), which overrides the
  editor's pick for that slot. Wind shows an arrow for the way it's blowing, then direction and
  speed (`SW 19 KM/H`; a narrow slot keeps the speed and drops the unit, then the letters).
- **Solid weather icons** in Garmin's style (sun, moon, partly cloudy, cloud, rain, snow, storm,
  fog, wind), shared with Claude Terminal.
- The **battery icon fills with the charge** (empty to four bars, or a plug while charging), like
  Garmin's own.
- **Data 07**, the dial at the bottom, is the live seconds until you pick a field for it — e.g.
  the Claude Fable meter — and then its tick ring gauges that field. *Always seconds* in the face
  settings (on the watch or in Garmin Connect) brings the seconds back.
- **Current Weather** shows the temperature with the **feels-like** temperature (`FL40°`) under
  it — Garmin has no feels-like complication, so the face reads it from the weather data itself.
- **Weather keeps going when the phone is away.** Garmin's weather only refreshes through the
  phone, so once the last reading is stale (1 h without the phone; 3 h if the phone is connected
  but has stopped syncing) the weather slot and the humidity, rain and wind fields switch to the
  **hourly forecast** the watch stored at the last sync, marked `~` (`~18°`, `~61%`) so a
  forecast never passes for a measurement. It lasts as long as that forecast runs (12 hours in
  the simulator); after that the fields go blank rather than show a reading hours old. Garmin's
  own high/low complication is not affected.
- **Hong Kong Observatory weather.** With an HKO station picked (*HKO weather station* in the face
  settings; default **Hong Kong Park**, *Off* for Garmin weather only), the weather slot and the
  humidity and wind fields show that station's **minute-by-minute readings** — temperature,
  humidity, and the 10-minute wind from the nearest anemometer — with HKO's own weather icon and a
  feels-like computed from them (`31° FL40°`). The face fetches them every 10 minutes through the
  phone, via a small Cloudflare Worker ([`garmin/hko-proxy/`](garmin/hko-proxy/README.md): a
  watch can't read HKO's minute feeds directly); if that's down it falls back to HKO's hourly
  report. No API key. An **HKO warning in force replaces the brand line**, coloured by severity:
  `VERY HOT`, `T8 NE`, `BLACK RAIN +1`. Chance of rain stays Garmin's (HKO has no hourly one), and
  when HKO's readings go stale (phone away, abroad) the face falls back to Garmin's weather.
- **Data 08** shows a **second time zone** until you pick a complication for it, labelled with
  the city's code (NY, CHI, LA, LDN, PAR, ZUR, DUB, MUM, SG, HK, SHG, TOK, SYD, AUC or UTC); the
  city (daylight saving automatic) is a face setting on the watch or in Garmin Connect.
- The default look is a **synthwave VFD**: a glowing IBM Plex Mono time (white hour, pink-to-coral
  minute, pink glow) with cyan data and a yellow accent, over a fine tube-style mesh,
  a pre-rasterised seconds dial and battery arc for crisp edges, and a thin outline time in
  always-on mode. The dial knocks a clean gap out of the minutes, Iron Grit style.

### Claude Terminal

- The three Claude meters as CLI rows (`5H`, `1W`, model) with bars, percentages and absolute
  reset times, under a `fenix@tactix ~ $` prompt and the time, in the **Doto** dot-matrix font — by
  default on a glowing green **retro tube** screen with CRT scanlines over a lit green background
  (Night Owl blue is the alternative). The scanline look is tuned in the layout editor's Scanlines
  panel ([garmin/faces/terminal/editor](garmin/faces/terminal/editor/README.md)).
- A segmented **battery bar** under the meters — Claude Grid's top battery arc, straightened (turns
  red at 20%).
- **Weather** at the top, like Rad Lad: the current condition icon (solid, Garmin-style; sun / moon by the watch's sunrise and sunset),
  the temperature and the feels-like temperature (`32° FL40°`), in the watch's units. With the
  phone away it switches to the stored hourly forecast, marked `~32°`, as Claude Grid does.
- **Hong Kong Observatory weather**, as on Claude Grid: the weather line reads the picked HKO
  station (default Hong Kong Park), and an HKO warning in force takes over the prompt line as a
  shell alert (`! VERY HOT`, `! T8 NE`), red for the serious ones.
- **Hold a meter row** to open Claude Usage; hold the weather line, the date or the battery bar
  to open the watch's weather, calendar or battery screen (Garmin's hold-to-launch).
- Settings — **on the watch** (hold the face → Settings) and in Garmin Connect for a store
  install: the **prompt text** (typed on the watch with its own keyboard — make the top line say
  whatever you like), the **Retro tube** theme (**the default**: green phosphor on a dark-green
  screen, Pip-Boy style, where *everything* glows like a tube — text, bars, battery, weather;
  switch it off for Night Owl), **Scanlines** (thin horizontal lines like an old monitor, in place
  of the VFD mesh; on by default) and **Show seconds**. A sideloaded face can only be set on the watch — Garmin Connect edits settings only
  for faces installed from the Connect IQ Store.
- VFD style by default (glowing time + full-face mesh).
- Always-on (low power): the time drops its glow (plain Doto dots, few lit pixels) and stays exactly
  where it was, its **seconds frozen** on the second the watch went to sleep, then `:00` from the
  next minute, the three Claude bars become outlines, and the
  grey tracks go, while the VFD mesh or scanlines stay — about 6% of the screen lit.

### Layout editors

Each face has a self-contained HTML designer — open it in any browser:
[`garmin/faces/grid/editor/claude-grid-editor.html`](garmin/faces/grid/editor/claude-grid-editor.html) and
[`garmin/faces/terminal/editor/claude-terminal-editor.html`](garmin/faces/terminal/editor/claude-terminal-editor.html).
Drag or arrow-key the elements, **Tab** between them, pick a **colour theme** (Claude, IV-22, Nord,
Dracula, Tokyo Night and other VS Code themes) and a **font** (56, incl. dot-matrix faces like Doto),
scrub a **preview time & date** to check for overlaps, and toggle the VFD look. Text is placed by the
watch's own layout rule, so the preview matches the simulator. **Copy settings** produces a block that
is built into the face.

### Install on the watch

Download the `.prg` for your watch from the [latest release](https://github.com/eugene8080/claude-usage-garmin/releases/latest)
(`ClaudeUsage-*` is the watch app, `CodexCursor-*` the Codex + Cursor app, `ClaudeGrid-*` /
`ClaudeFace-*` the two faces; `fenix847mm` is the fēnix 8 / tactix 8 47 & 51 mm) or build one (below).
Connect the watch by USB with its screen **awake and unlocked** and drag the file into
**`GARMIN/Apps`**. Install the watch app and whichever face(s) you want — and Codex + Cursor if a
face should show those — then **open each app once** so it registers its background publisher; pick
the face from the watch's face list. From a checkout on Windows,
`python garmin/tools/sideload.py grid terminal app feed` does the copy for you: it takes each project's
newest build for your watch, prints how old it is, and confirms the file reached the watch
(`--list` shows what it would pick).

```bash
monkeyc -f garmin/faces/grid/monkey.jungle -o ClaudeGrid.prg -y <developer_key.der> -d fenix847mm -r
```

Needs the Connect IQ SDK and a developer key; each project's README has the details (fonts, the
VFD assets and the generators that make them). Build from a full checkout: the jungles pull shared
resources from `garmin/shared/` by relative path, so a project folder copied out on its own won't compile.

### If the watch's numbers go stale

The watch app shows how old its numbers are (*"updated 12m ago"*, amber past an hour). The phone app's
status screen shows why, on its **watch:** line — the result of the last send and when a send last
reached the watch. **Test fetch now** runs a fetch and a send on the spot.

- ***"stopped by the phone before it finished"*** — the phone's battery manager froze the app mid-send.
  Common on **Oppo / OnePlus / realme (ColorOS)**, which re-freezes a background app about 5 s after
  waking it: the fetch and the widget fit in that window, the Bluetooth send does not. Fix: *Settings →
  Apps → App management →* **Claude Usage** *→ Battery usage →* turn on **Allow background activity**
  and **Allow auto launch** — and the same for **Garmin Connect**.
- ***"no watch connected"*** — Bluetooth is off or Garmin Connect lost the watch; open Garmin Connect.
- ***"Claude Usage app is not installed on the watch"*** — sideload `ClaudeUsage-*.prg` (above).
- ***"sent to … (Codex + Cursor app not installed)"*** — Claude Usage got the numbers; the Codex and
  Cursor complications won't update until `CodexCursor-*.prg` is installed. Harmless if no face shows them.

---

## ⚠️ Unofficial: use at your own risk

Neither Anthropic, OpenAI nor Cursor offers a public API for subscription usage, and neither does Orca for its phone link. The widget talks to desktop Orca the way Orca's own phone app does — the same versioned, end-to-end encrypted mobile protocol, ported from Orca's open-source code (see [docs/orca-protocol.md](docs/orca-protocol.md)) — and Orca in turn reads each provider's internal usage endpoints with your existing sign-ins. An Orca update can change that protocol, and a provider can change its endpoint, at any time. It is not a sanctioned integration, so use it for your own accounts only.

## ✨ Highlights

- **Four providers, one widget each.** Claude: `5H`, `1W` and the per-model `1W Fable` cap. Codex: `5H` and `1W`. Cursor: the monthly plan plus its `Auto` and `API` pools. Antigravity: its Gemini `5H` and `1W` (the "Claude and GPT models" pool is not shown). Each row shows when it resets, and a row Orca has no numbers for is left out.
- **Usage grid (2×1).** All seven windows at once, GitHub-contribution style:
  - rows: Claude `5H` / `1W` / `FA`, Codex `1W`, Cursor `PL` / `AU` / `AP`;
  - 10 boxes per row, each worth 10 %, coloured with that row's gradient;
  - the box a percentage lands in is shaded by how far into it the usage is, and shows the number;
  - each row's reset time on the right.

  Designed in [docs/widget-editor/usage-grid-editor.html](docs/widget-editor/usage-grid-editor.html), and drawn natively (no picture of the widget).
- **Refreshes itself.** A background job updates every ~15 minutes; tap a widget to force an immediate refresh.
- **Pair once.** One QR scan from Orca; no provider passwords or cookies on the phone. You pair again only if you revoke the device in Orca.
- **Resizes freely.** The full stacked layout fits even a one-row (3×1) widget; narrower or shorter sizes get compact layouts. Adapts to light & dark themes.

## 🛠 How it works

Desktop Orca already fetches every provider's usage with the sign-ins on your computer (Claude Code's login, Codex's, Cursor's). The phone pairs with Orca as one more mobile device — the pairing QR carries the computer's address, a device token, and Orca's public key — and every ~15 minutes a `WorkManager` job opens Orca's mobile WebSocket (port 6768), runs Orca's E2EE v2 handshake (X25519 + HKDF-SHA256, XSalsa20-Poly1305 frames, pinned to the paired key), and makes one `accounts.list` call with `refreshUsage`. The reply holds each provider's windows as `{usedPercent, windowMinutes, resetsAt}`; the app stores them per provider, re-renders the widgets, and pushes the numbers to the watch apps. When Orca can't be reached (computer off, no Tailscale) the widgets keep their last numbers and show the stale dot once they are over 31 minutes old; when Orca refuses the device (revoked) they show *“Tap to pair with Orca”*. The protocol details and how they were verified are in [docs/orca-protocol.md](docs/orca-protocol.md).

The widget picks a layout from the size you resize it to. A **Full** layout stacks the meters, each with its label, bar, percentage and *“resets in”* — down to a single home-screen row, where it tightens its type and spacing to fit the title and all three meters (the layout reads the widget's exact size rather than snapping to preset buckets); a **Short** layout sets the three meters side by side for a widget squeezed below a normal row; and a **Compact** layout stacks mini bars for a narrow widget. The Claude mark and title appear once there's height to fit them, and *“resets in”* shortens to a bare countdown when narrow. All three adapt to light and dark themes, and a small amber dot appears when the numbers are stale.

## 🔒 Security notes

The phone holds no provider credentials — those stay with Orca on the computer. It stores only the Orca pairing (address, device token, Orca's public key) in `EncryptedSharedPreferences` backed by the Android Keystore, and `android:allowBackup="false"` keeps it out of cloud backups. The device token lets its holder read what the Orca phone app can, from wherever the computer is reachable; revoke it in **Orca → Settings → Mobile** if the phone is lost. The link is plain `ws://` at the transport level (the app allows cleartext for that reason), but everything after the opening hello is end-to-end encrypted and authenticated against the key pinned at pairing, so a spoofed or tampered connection fails the handshake. Upgrading from a claude.ai build deletes the old `sessionKey` cookie on first start. No secrets are stored in the repo or baked into the APK.

---

<details>
<summary><b>🧰 Build from source</b></summary>

<br />

You only need this if you want to build the APK yourself instead of downloading it.

**Requirements:** JDK 17, the Android SDK with platform 36, and the bundled Gradle wrapper.

**1. Point Gradle at your Android SDK** by creating `local.properties` in the project root (gitignored):

```properties
sdk.dir=/path/to/your/Android/Sdk
```

**2. Build the debug APK:**

You can skip all of this by letting CI do it — push a branch and download `app-debug.apk`
from the run under [Actions](https://github.com/eugene8080/claude-usage-garmin/actions).
To build locally:

```bash
./gradlew :app:assembleDebug
```

**3. Install it.** The APK lands at `app/build/outputs/apk/debug/app-debug.apk`. Enable USB debugging (Settings → System → Developer options → USB debugging), plug in the phone, and run:

```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

Or copy that APK to the phone and tap it to sideload it directly.

**Cutting a release.** Push a `v*` tag and `.github/workflows/build.yml` publishes the APK
to Releases as `claude-usage-widget.apk`, which is what the download button resolves to.
It is signed with the debug key unless you add four repository secrets — `KEYSTORE_BASE64`
(the keystore, base64-encoded), `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD` — in which
case CI signs it with your release key. To create a keystore for that:

```bash
keytool -genkeypair -v -keystore release.keystore -alias claude-usage-widget \
    -keyalg RSA -keysize 2048 -validity 10000
base64 -w0 release.keystore   # paste into the KEYSTORE_BASE64 secret
```

`release.sh` does the same thing locally instead, from a `.signing/keystore.properties`.

**Project layout:**

| Path | What lives there |
| --- | --- |
| `app/.../orca` | The desktop Orca link: pairing-code parsing, the E2EE v2 session and NaCl primitives, and the one-call WebSocket client ([docs/orca-protocol.md](docs/orca-protocol.md)). |
| `app/.../data` | Encrypted storage, the `accounts.list` parser, and the repository that runs a fetch and records the link state. |
| `ui/MainActivity.kt` | The pairing / status screen. |
| `widget/` | The Glance widgets (one per provider, plus the usage grid) and their layouts. |
| `work/` | Background refresh scheduling. |
| `watch/WatchBridge.kt` | The push to the Garmin watch app — the phone side of [`garmin/CONTRACT.md`](garmin/CONTRACT.md). |
| `garmin/` | The Connect IQ watch app, the watch faces, their shared files and the phone↔watch contract (see [On your Garmin watch](#-on-your-garmin-watch)). |

</details>
