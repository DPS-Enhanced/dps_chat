# dps_chat

A command box and nothing else, for FiveM for GTAV Enhanced. No chat feed. `/me`, `/do` and
`/try` show over heads.

## What it is for

DPS is a voice city. A text feed is clutter. Players and staff still need to run a command now
and then, and they need to see which ones they may run.

This gives them one box, in the DPS look. It shows only when it is opened, and nothing stays on
screen after.

## What it does

- **Press T.** The box opens at the front of the status strip, bottom left, with a small mark.
- **Type.** Matching commands list above it, with what each one needs: `/fine [id] [amount]`.
  The one in focus lights up cream.
- **Enter** runs it. **Esc** closes. **Tab** completes. **Up** and **Down** move through the list,
  or through your last 30 commands.
- **There is no feed and no log.** Messages other scripts send to chat are dropped.
- **`/me`, `/do` and `/try`** show as small bubbles over the head of the player who typed them.
- **A player only sees server commands they may run.** The server decides that list.
- Other scripts can draw the same bubbles over an NPC, a vehicle, an object or a spot.

It takes the place of the game's own chat.

## The look

Version 1 of the [DPS look](https://github.com/DPS-Enhanced/dps-enhanced/blob/main/docs/design-language.md):
round, cream, a small sun, haze, and the row in focus lit. No blur.

**This resource has no page of its own.** The box, the bubbles and the ring are drawn on the
[DPS HUD](https://github.com/DPS-Enhanced/dps_hud)'s page, so the city has one screen layer
fewer. Every page a resource opens is one more layer over the game, even when it shows nothing.
This script keeps every rule: which commands a player sees, what a command does, who gets a
bubble.

Nothing is loaded from the internet.

Sizes are drawn for a screen 1080 high and scale with the screen.

## How it is kept safe

- **The server decides which commands a player is offered.** A command is listed when the player
  passes its permission, `command.<name>`. A hidden command is still refused by the game if it is
  typed anyway. Commands registered on the player's own game, and commands a script has sent a
  suggestion for, are always listed.
- **The box cannot keep the keyboard.** If the page has not taken the keyboard within 2 seconds,
  the game takes it back and the box closes.
- **Everything typed is shown as plain text,** never as HTML. Text is cleaned on the server and
  again on every player's game.
- **The `/try` result is rolled on the server.** A player cannot choose it.
- **A bubble goes only to players within 25 metres,** in the same world as the sender.
- **Every server event is rate limited for each player.**

| Action | Limit |
|---|---|
| `/me`, `/do`, `/try` | 1 every 3 seconds. The same line within 10 seconds is dropped. |
| Asking for the command list | 1 every 10 seconds |
| Reading the box spot or ring spot | 1 every 5 seconds |
| `/chatbox` and `/mapring` open, save, reset | 1 every 2 seconds each |

## Commands

| Command | Who | What it does |
|---|---|---|
| `/me [action]` | Everyone | A bubble over your head, in italics |
| `/do [description]` | Everyone | A caption over your head |
| `/try [action]` | Everyone | A bubble with a 50/50 result rolled on the server |
| `/chatbox` | Staff | Drag the box somewhere else, for every player |
| `/mapring` | Staff | Place a ring around the round minimap, for every player |

`/chatbox` and `/mapring` need the `admin` permission. Enter saves, Esc cancels, R resets. For
`/mapring` the arrow keys nudge the ring.

## For other scripts

**Bubbles.** Both calls are on the player's own game.

```lua
local id = exports.dps_chat:ShowBubble(ped, 'Welcome to the shop.', {
    tag = 'Marcus',     -- the short name on the chip. Up to 16 characters.
    kind = 'npc',       -- 'npc', 'info', 'me' or 'do'
    duration = 5000,    -- milliseconds. 30000 at most.
    range = 15.0,       -- metres. 60 at most.
    offset = 0.1,       -- extra height, in metres
})

exports.dps_chat:ClearBubble(id)    -- or pass an entity, to clear every bubble on it
```

`target` is an entity that exists, or a `vector3`. The text is cleaned the same way as `/me`.
At most 3 bubbles on one target and 40 in all. Over a limit the call returns `nil` and shows
nothing.

**It answers to the name `chat`.** A script that depends on `chat` still starts.

- `chat:addSuggestion`, `chat:addSuggestions` and `chat:removeSuggestion` work. Suggestions are
  kept and shown in the box.
- `chat:addMessage`, `chatMessage`, `chat:clear` and the template and mode events are accepted
  and ignored.
- The game's own chat export `addMessage` exists on both sides and does nothing, so the call
  does not fail. A script that calls any other export of the game's own chat will fail.

## Requirements

- [dps_hud](https://github.com/DPS-Enhanced/dps_hud), whose page draws the box and the bubbles
- `dps_core` is not needed. With it, the box writes to the troubleshooting log, and closes when
  `dps_core` fires `dps_core:unstick`.

No framework is needed.

Do not run it beside another chat.

## Install

It comes with the pack. Put `ensure dps_chat` in `server.cfg` in place of `ensure chat`, before
the scripts that register command suggestions.

To let staff move the box and the ring, in `permissions.cfg`:

```
add_ace group.admin admin allow
```

## Settings

There is no config file. These are constants in the code.

| File | Constant | Default | Meaning |
|---|---|---|---|
| `shared/logic.lua` | `Logic.MAX_TEXT` | 120 | Longest bubble text, in characters |
| `shared/logic.lua` | `Logic.BUBBLE_GAP_MS` | 3000 | Time between two bubbles for one player |
| `shared/logic.lua` | `Logic.REPEAT_MS` | 10000 | The same line inside this time is dropped |
| `server.lua` | `BUBBLE_RANGE` | 25.0 | Range in metres for `/me`, `/do`, `/try` |
| `client.lua` | `SHOW_MS` | 7000 | How long a bubble stays |
| `client.lua` | `RANGE` | 25.0 | How far away a bubble is drawn |
| `client.lua` | key | `t` | The key that opens the box. A player can change theirs in Settings, Key Bindings, FiveM. |
| `web/chat.css` in `dps_hud` | `.box` | on the status strip, bottom left | Where the box sits, and its width |

If you change `BUBBLE_RANGE`, change `RANGE` to match. The server decides who gets a bubble. The
player's game decides when one is too far to draw.

The helpers in `shared/logic.lua` have tests. From the resource folder: `lua5.4 tests/run.lua`.

## What is planned

- A small mark beside a staff command in the list.
- For staff: a way to pin the box open, and a long answer shown in a pane.

## Known limits

- The `/mapring` default spot was set for an older HUD and will want placing again.

## Licence

GPL-3.0-or-later. See `LICENSE`.

## Recent changes

- **30 November 2026, v2.2.0.** The game takes the keyboard back if the box cannot use it. The
  page says when its text field has the keyboard. If it has not said so within 2 seconds, the
  box closes. The box also closes when `dps_core` fires `dps_core:unstick`. Opening and closing
  are written to the troubleshooting log in `dps_core`, when it is running. The stock chat's
  export `addMessage` now exists on both sides and does nothing, so a call to it does not fail.
- **29 November 2026, v2.1.0.** The box, the bubbles and the ring are drawn on the DPS HUD's
  page. This resource no longer has a page of its own, so the city has one screen layer fewer.
  Nothing changes for a player or for a script that shows a bubble.
- **29 November 2026, v2.0.0.** Brought to FiveM for GTAV Enhanced as `dps_chat`, in version 1
  of the DPS look. The box moved to the bottom middle. The bubbles match. The fonts ship inside
  the resource.