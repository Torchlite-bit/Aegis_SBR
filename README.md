# Aegis: Single Button Rotation (v1.2.69)

**One button. Your whole rotation.**

[![Discord](https://img.shields.io/badge/Discord-join%20us-5865F2?style=flat-square&logo=discord&logoColor=white)](https://discord.gg/Hr66t25vE7)
[![RavenCraft](https://img.shields.io/badge/RavenCraft-1.18.1-1e1e1e?style=flat-square&labelColor=555)](https://ravencraft.io/)
[![CapyCraft](https://img.shields.io/badge/CapyCraft-1.18.1-8B5A2B?style=flat-square&labelColor=555)](https://capycraft.io/)
[![Octo WoW](https://img.shields.io/badge/Octo%20WoW-1.18.1-8A2BE2?style=flat-square&labelColor=555)](https://octowow.st/)

[![SuperWoW](https://img.shields.io/badge/SuperWoW-Required-C41E3A?style=flat-square&labelColor=555)](https://github.com/balakethelock/SuperWoW)
[![Nampower](https://img.shields.io/badge/Nampower-Required-C41E3A?style=flat-square&labelColor=555)](https://github.com/brues-code/nampower)
[![UnitXP_SP3](https://img.shields.io/badge/UnitXP__SP3-Required-C41E3A?style=flat-square&labelColor=555)](https://codeberg.org/konaka/UnitXP_SP3)
[![ClassicAPI](https://img.shields.io/badge/ClassicAPI-Recommended-ff8c00?style=flat-square&labelColor=555)](https://github.com/brues-code/ClassicAPI)
[![SCRM](https://img.shields.io/badge/SCRM-Recommended-ff8c00?style=flat-square&labelColor=555)](https://github.com/brues-code/SuperCleveRoidMacros)

A 1.12 rotation is a lot of buttons and a lot of bookkeeping — which debuff fell off, is
the proc up, do I have rage for that. Aegis puts the whole thing on **one key**. Every
press evaluates your class, spec, resources, procs, and debuff windows, then fires the
single best ability for that instant. No macro spaghetti, no clipping the global cooldown.

> Built for the **1.18.1** vanilla-plus servers — [Octo WoW](https://octowow.st/) and
> [Capy WoW](https://capycraft.io/) — which run the original **WoW 1.12 (vanilla)** client on
> **Lua 5.0**. Not Classic. Not retail. Real vanilla, with 1.18.1's custom class changes
> baked in.

**[💬 Join the Discord](https://discord.gg/Hr66t25vE7)** for help, bug reports, and rotation
feedback.

> ⚠️ **Active beta.** Rotation logic and general functionality can still have rough edges.
> Watch your combat closely in dungeons and raids, and tell us what misbehaves — feedback is
> what sharpens the per-class priorities.

---

## Contents

- [What it does](#what-it-does)
- [Requirements](#requirements) — the client mods Aegis is built on
- [Install](#install)
- [Using it](#using-it) — the macro, and the one thing melee must do
- [Class modules](#class-modules) — all nine, in detail
- [Commands](#commands)
- [A few honest notes](#a-few-honest-notes)
- [Under the hood](#under-the-hood)
- [Something broken?](#something-broken)
- [Contributing](#contributing)

---

## What it does

**One press, one cast.** Each press walks your spec's priority list top-down and fires the
first ability whose conditions pass, then stops. Strict single-cast — it never tries to
stack two casts into one press and clip your own global cooldown.

**It reads the fight, not a script.** Resources, proc windows, debuff timers, combo points,
target health, stance/form, range, and your own toggles all gate the list. Target debuffs
resolve through SuperWoW **spell IDs**, so upkeep is rank- and locale-proof (clients without
SuperWoW fall back to icon matching).

**It grows with your character.** Every ability is gated on whether you've actually learned
it, so the same profile plays a level 1 character and a raider — spells switch themselves on
as you train them, and the panel marks anything untrained as *(not learned)*.

**Profiles, per character - and as text.** Keep *Leveling*, *Raid*, and *PvP* setups side by side and
switch instantly. **Share** turns the saved profile into a string to paste to another player of
your class (Discord-safe, compressed, only what differs from the defaults - it fits a Discord
message); pasted back in, **Import** creates it as a new profile. For the classes whose rotation branches by spec, the config window shows a
**spec tab rail** and only the active spec's controls — the tab you're on *is* the mode the
rotation runs.

**It remembers what cannot be hit.** When the client reports a DoT or bleed as *immune*, the
mob's name goes into a small table shared by the whole account (`/sbr immune` lists it), and
that spell is not sent to that kind of mob again — on any character, in any later session.
Only the DoTs and bleeds the rotation sends itself are learned; weapon poisons and procs are
not. A boss shield phase, where everything is immune at once, is recognised and not recorded.
`/sbr immune forget <name>` corrects a wrong entry.

**Three targeting modes.** **Auto** grabs the nearest enemy when you have none, **Manual**
defers entirely to you or an assist addon, and **Assist** mirrors a party/raid member's
target — matched **by GUID**, so a same-named mob from another group is never mistaken for
theirs. Ranged modules opt out of Auto so they never pull something at random.

**A config panel, not a config file.** Flat-dark theme, class-coloured accents, bundled
*PT Sans Narrow*, one clean row per setting (toggle · label · slider · value), plus a
draggable minimap button with its own options panel, which opens on whichever side of the button has room.

**Upkeep monitors (opt-in).** Two independent helpers, toggled from the minimap right-click
panel. A **buff monitor** watches the self-buffs you choose and pops a clickable rebuff
button when one drops — its watch list is kept **per context (Solo / Party / Raid)**, since
what you keep up alone is not what you keep up in a raid; Party and Raid follow the Solo list
until you give them their own. Weapon slots are watched too: a shaman gets the same prompt
when a **weapon imbue** lapses, which the class panel's auto-apply cannot cover on its own
(that stands down in combat unless you opt in). A rogue **poison Quick Bar** puts up to four
poison presets on a
movable bar — left-click for main hand, right-click for off hand, with charge and
time-remaining bars — and applies whatever rank is in your bags. (Poisons need a real click,
so they're always button-driven, never fired from the rotation macro.)

**Weapon-enchant awareness (opt-in).** Reads your live temporary weapon enchant — presence
*and* time remaining — powering **Shaman imbue upkeep**: it auto-applies out of combat,
reminds you in combat, and never overwrites an existing imbue behind your back or spends a
global cooldown mid-fight unless you say so.

**An upcoming-spell window (opt-in).** The *Upcoming spell window* box in the minimap
right-click panel shows what your **next press would do** right now, and the condition that
decided it — useful for learning a spec, and for answering "why did it cast *that*".

It cannot lie to you, because it is not a second implementation: it runs the active module's
real rotation in a **decide** mode where the cast and state-change operations record instead
of firing. There is only one priority list, so the window and the press cannot disagree.
Available for all nine classes.

It deliberately shows **one** ability rather than a queue. Follow-up rows were built and then
removed: they were correct often enough but hardly ever *changed*, so they carried no
information and only made the window taller. Predicting properly would mean simulating energy,
the global cooldown and combo points — and the rotation reacts to procs (*Clearcasting*, the
parry window for *Riposte*, *Nightfall*) that cannot be predicted even in principle.

**A pet window (Hunter, opt-in).** *Show pet window* in the Hunter panel. Level, experience
toward the next level, and happiness, in a frame small enough to leave on screen — all of it
is in the default Pet Details panel too, the point is that it is glanceable instead of
something you open a frame to check. The **border** carries the happiness (green happy, yellow
content, red unhappy), because that is the part you act on and colour reaches you across the
screen in a way a number does not. When the happiness **drops**, the raid-warning sound plays
(a second sound on Unhappy), a warning appears in the middle of the screen and the border
flashes for a few seconds - *Sound when the mood drops* switches the sound off. Feeding stays
with you; the client does not let an addon feed on its own.

There is deliberately no countdown to the next loyalty level: the client exposes no progress
within a level, and a measured one restarted at every zone line — a zone change dismisses the
pet for a moment, which looks exactly like a new level starting.

**A range window (opt-in).** `/sbr range`, or the *Range window* box in the minimap
right-click panel. Distance to your target on a scale banded into **melee · dead zone ·
ranged**, with the frame border carrying the same verdict so you can read it out of the
corner of your eye instead of looking at it.

The dead zone is the point. A hunter has *three* zones, not two — melee reach, then a gap
where neither melee nor ranged works, then the ranged band — and that gap is invisible in a
text label. Pure casters simply have no melee zone and the same drawing shows that. The band
edges **calibrate themselves** by watching where the engine's own range verdict flips, because
melee reach includes the *target's* hitbox and so differs per mob: a large boss is reachable
from further out than a small humanoid at the same distance.

The **distance itself needs no ClassicAPI** — UnitXP_SP3 is required anyway and resolves
mobs, so there is always a real number. ClassicAPI sharpens the *band edges*; without it they
fall back to flat thresholds and say so with a trailing dot. The two sources measure slightly
differently (centre-to-centre versus hitbox-adjusted), so the learned edges are discarded
automatically if the source ever changes, rather than leaving the marker drifting against
bands learned in the other unit.

---

## Requirements

**SuperWoW is the one Aegis genuinely can't work without.** The rest of the stack is the
recommended 1.18.1 setup — install it all and everything behaves as documented.

| Mod | | Why, specifically |
|---|---|---|
| **[SuperWoW](https://github.com/balakethelock/SuperWoW)** | Required | The backbone. Healer specs cast on a **unit without dropping your target** (`CastSpellByName(spell, unit)`) — that's SuperWoW-only, and there's no fallback. It also supplies unit GUIDs (GUID-matched Assist targeting), `UNIT_CASTEVENT` (Auto Shot timing, Shaman totem tracking, Warlock cast confirmation), `SpellInfo` spell-ID debuff resolution, and weapon-enchant info. ↳ [Features wiki](https://github.com/balakethelock/SuperWoW/wiki/Features) |
| **[Nampower](https://github.com/brues-code/nampower)** | Required | Spell queueing and cast timing, so a press during the tail of a cast fires the instant it's legal instead of eating your latency. Every queued cast falls back to a plain cast if it's missing, so the addon still *runs* — but cast-time rotations and the Hunter's Steady Shot weave lose their clip-free timing. |
| **[UnitXP_SP3](https://codeberg.org/konaka/UnitXP_SP3)** | Required | Accurate distance and line-of-sight checks. **Since v1.1.9 Aegis calls it directly**: it is what puts a real number in the range window, for players *and* NPCs, on every client — SuperWoW's positions resolve only for players. It also remains a hard requirement of SuperCleveRoidMacros' distance and enemy-count conditionals. |
| **[SuperCleveRoidMacros](https://github.com/brues-code/SuperCleveRoidMacros)** | Recommended | Conditional macros alongside Aegis; it also takes over auto-attack handling when present. |
| **[ClassicAPI](https://github.com/brues-code/ClassicAPI)** | Recommended | A DLL backporting the modern Blizzard API to 1.12. **Used since v1.1.9, and every use degrades cleanly without it.** It supplies what 1.12 simply cannot: real remaining time and a caster for a debuff on an *enemy*, exact spell range including minimum range and the target's hitbox, live totem tracking that sees a totem **destroyed** rather than expired, and (since v1.2.28) a way to start Auto Shot, the wand and the melee swing that can never switch them off. `/sbr capi` reports what it found. See [`docs/research-classicapi.md`](docs/research-classicapi.md). |

---

## Install

1. Download this repo (**Code → Download ZIP**, or clone it).
2. Drop the folder into:
   ```
   World of Warcraft/Interface/AddOns/Aegis_SBR
   ```
3. **The folder must be named exactly `Aegis_SBR`** — GitHub's ZIP unpacks as
   `Aegis_SBR-main`, so rename it or the client won't load the addon.
4. Restart the client. Tick **Load out of date AddOns** if prompted.

Keep the bundled `Icons/` and `Fonts/` subfolders intact — they're the UI's textures and
typeface. (Without `Fonts/` the window silently falls back to the client's default font.)

> **After any update that adds textures, do a full relog** — log out to character select and
> back in. The 1.12 client only scans for new texture files at login, so `/reload` alone can
> leave custom art missing.

<details>
<summary><b>Upgrading from AutoRota (pre-0.14.0)?</b></summary>

The addon folder is now `Aegis_SBR`. **Delete the old `Interface\AddOns\AutoRota\` folder**
so both can never load at once.

Your per-character profiles migrate automatically on first login (`AutoRotaDB` → `AegisDB`,
with the old data kept as a rollback backup for a few versions). **Back up your `WTF\`
folder before that first login.**

If your profiles don't appear: log fully out and copy your character's old saved-variables
file — `WTF\Account\<ACCOUNT>\<Realm>\<Character>\SavedVariables\AutoRota.lua` →
`Aegis_SBR.lua` in the same folder — then log back in. (Clients that keep per-character
variables in one combined `SavedVariables.lua` won't need this.)

`/sbr` is the primary command now, with `/aegis` as the long form; `/ar` still works
everywhere as a legacy alias.
</details>

---

## Using it

Your entire combat macro is one line. Put it on your bar and press it. Repeatedly.

```
/sbr
```

Open the config window with `/sbr ui` (or left-click the minimap button) to manage profiles,
flip abilities on and off, and set your thresholds.

| Do this | Get that |
|---|---|
| `/sbr` | Fire the rotation — this is your one button |
| `/sbr ui` | Open the configuration window |
| `/sbr list` · `/sbr use <name>` | See your profiles · switch to one |
| `/sbrmap` | Show/hide the minimap button (right-click it for options) |
| `/sbr debug` | Dump live buff/debuff names — the first stop when something won't fire |
| `/sbr trace` | Per-press log of what the rotation decided and why |
| `/sbr range` | Distance-to-target window with a melee / dead-zone / ranged scale |
| `/sbr pet` | Show/hide the Hunter pet window |
| `/sbr capi` | What ClassicAPI is providing (or that it isn't installed) |

> ### 🗡️ Melee: put **Attack** on an action bar
> Aegis keeps your white swing going by toggling the standard **Attack** ability, which it
> finds by scanning your bars. If it isn't on one, you'll fire abilities without swinging in
> between. Drag **Attack** from your spellbook (**P** → *General*) onto any free slot.
>
> **Druids especially:** Cat/Bear form **replaces your main bar**, so **Attack** must sit on
> a bar that stays visible while shifted (a side bar or the bottom-right bar) — not slots
> 1–12.
>
> *Exception:* running **SuperCleveRoidMacros**? It manages attacks, and Aegis leaves this
> alone.

> ### 🏹 Hunters: put **Auto Shot** on an action bar
> Auto Shot detection is most reliable when the ability is on a bar (**P** → *General*). If
> you use the melee weave, put **Attack** there too so *Raptor Strike* has swings to ride.

---

## Class modules

All nine classes, each with its own rotation module and config panel. Everything below is
`(Beta)` — expand a class for the full detail.

<details>
<summary><b>🛡️ Paladin</b> — roleless seal model, melee-capable healer</summary>

Engineered around an intelligent "Roleless Seal Model" optimized for low-level leveling up to high-tier raiding:
- **Debuff Upkeep:** Automatically tracks target judgement debuffs by exact spell name (SuperWoW spell ids, with texture fallback). Applies your chosen *Debuff Seal* (e.g., *Seal of the Crusader* or *Seal of Wisdom*) exactly once per mob, then switches immediately to your *Damage Seal*.
- **Low-Level Safety Guard:** Built-in safeguards automatically bypass the Judgement/Debuff loop if your Paladin is under level 10 and hasn't learned `Judgement` yet, keeping your damage seal active as a permanent auto-attack buff.
- **Hysteresis Resource Management:** Fully configurable independent health and mana safety floors. When triggered, the engine swaps to *Seal of Light* or *Seal of Wisdom* until your resource stabilizes back to your high threshold.
- **Seal Twisting Support:** If enabled, delays damage judgements until precisely `< 0.4s` before your next white swing to combine weapon procs and judgements simultaneously.
- **Exact Melee Range:** The melee layer asks the client whether a real strike would reach, rather than using the smallest distance band 1.12 offers — which is about 9.9 yards, roughly twice a melee reach, and had the rotation spending presses on abilities the client then refused. The exact test needs ClassicAPI; without it the old band is used, unchanged.
- **Talent-Aware Strikes:** Two toggles pick which strikes you use — *Holy Strike* and *Crusader Strike*. Enable one alone to use **only** that strike; enable both to reveal a **strategy** dropdown. **Auto DPS** reads your spec: without *Vengeful Strikes*, *Crusader Strike* builds *Zeal* to 3 stacks and *Holy Strike* fills (still returning mana/health to the group); with the talent, *Holy Strike* opens for *Holy Might* and is kept up while *Zeal* is ramped — if both buffs would fall in the same 6s window, *Zeal* wins. **Tank block** keeps *Crusader Strike*'s *Zealous Defense* block buff loaded (consumed on the next block) and spends every other global on *Holy Strike* for threat (*Righteous Strikes*). **HS, then alternate** opens every fight with *Holy Strike* and then strictly alternates the two. Every tab of the paladin panel keeps its own settings. Also `/sbr strike off|hs|cs|auto|tank|alternate` for a mid-fight keybind.
- **Mana Downranking (opt-in):** *Downrank when low* casts lower ranks of your strikes as raw mana drops, to keep swinging while leveling. Thresholds use absolute mana (not percent), so a full pool stays at top rank and only a near-empty pool steps down, always clamped to your highest known rank: the strike goes out at the highest rank the mana pays for. On the Solofarming tab the switch reads **Crusader Strike at rank 1** and does exactly that — there the strike only resets Holy Shock, and the reset keeps trying until Holy Shock is back, also while you are below its line.
- **Consecration (opt-in):** An AoE filler cast on cooldown when enabled. Because the 1.12 client cannot reliably count nearby enemies, it is a manual toggle — the *Consecration (AoE)* checkbox, or `/sbr aoe` for a quick keybind flip. It sits last in the priority so it never delays your strikes, *Holy Shield*, seal/Judgement upkeep, or *Hammer of Wrath*, and is held during mana recovery.
- **Exorcism (opt-in):** Cast on cooldown against *Undead* and *Demon* targets (creature type is where this starts, not where it ends — one refusal that is not range, sight or cost and Exorcism is dropped for that target, so a mob whose type tag lies cannot hold the rotation), at **priority two, directly behind *Hammer of Wrath*** — ahead of the strike, *Holy Shield*, *Consecration* and the seals, because a rare nuke on its own cooldown should not be waiting for a strike that returns in three seconds. On the Solofarming tab it stays behind the self-heal and *Holy Shield*. Still paused while recovering mana, which is silent and has no opt-out of its own: if it looks ready and never fires, `/sbr trace` names the reason (`exo=MANA MODE`, `exo=wrong type`, ...) along with the target's creature type. **The creature type is only the starting point:** if the client refuses the cast for a reason that is not range, line of sight, cost, facing or cooldown, Exorcism is dropped for that target and the rotation moves on. A tag can be wrong — a quest turns one boss human and leaves the Undead type in place — and without this the whole fight is spent on a spell that cannot go out. Tracked per target, so a new pull tries once and then stays quiet.
- **Heal Mode (`/sbr heal on`):** Turns the Paladin into a group healer that still DPSes between heals. It runs even with no attackable target, so it works at range, and heals via SuperWoW's unit-argument cast without dropping your current target. When the client refuses a cast for **line of sight** — the one thing no range API can tell you in advance — that unit is stood down for a few seconds instead of being picked again on the next press (all healers, and the mage's decursing). **Spell and rank are chosen in two steps:** *Holy Light* only when the target is below the **Holy Light below** line **and** no *Flash of Light* is big enough to cover the deficit — otherwise the fast heal carries it; then, within that spell, the largest rank whose heal still lands *under* the deficit, so a cast falls just short rather than spilling over. A **Toggle HPS mode** button drives that one threshold to either end: *Flash of Light only* for a geared paladin, *Holy Light whenever it is the bigger heal* for a levelling one. **Minimum and maximum rank** per spell are yours to set. The `+healing` bonus is read from your gear automatically (override with `/sbr healpower <n>`) and *Healing Light* and *Holy Power* are factored in — *Divine Favor* deliberately is **not**, because it raises crit chance rather than the size of a cast that does not crit. *Holy Shock* is used **only as an instant heal** here (never for damage), for emergencies below a configurable % — that threshold and nothing else. **Who gets the heal** is its own section: an explicit friendly **target outranks everything** including pets, **aggro** is read for real (who a mob is actually attacking, plus anyone losing health), a **self threshold** stops you spending the group's cast on yourself while somebody else could use it, and there are **pet priority**, **raid subgroup filters** and an ordered **priority list**. Priority is expressed as a health handicap that may reorder the queue but never remove anyone from it. **Overheal cancel** abandons a heal already in flight once it has become mostly waste, and an **emergency bubble** stops everything and raises *Divine Shield* below a health share you choose (off by default). **Holy Strike** goes out on cooldown in the gaps between heals, with two optional sliders to restrict it in a raid — and a **Before healing** switch (off by default) that puts it ahead of the healing itself whenever you are in melee range, because it splash-heals the group and returns mana in the same swing where a direct heal does neither; the cost is a global cooldown a heal wanted, and your control is simply stepping out of melee. **Two seals** (*Seal and judgement*): the one **judged onto the mob** once per mob — Light for the group's health, Wisdom for its mana — and the one **kept up while swinging** (default Wisdom), never cast over a judge seal still waiting for its Judgement. Both run **above** the healing when they are missing, since they pay for every heal after them and had no chance of being reached from below it. Also **Reload Holy Shock** weaves *Crusader Strike* to reset the emergency instant where *Blessed Strikes* is talented. The seal upkeep needs no target (it is a self buff); only the optional judgement does. The **Tank · Solofarming · DPS · Healer tabs** switch the mode, and the tab you are on **is** the active mode. **Dispelling** is a section of its own: *Cleanse* (poison, disease, magic) or *Purify*, with a **Cure first above** slider that sets the crossover between curing and healing. Off by default. **Pets are included** — they carry afflictions like anybody else — appended after the players, since within one affliction type the order decides who is cured first.
- **Damage fillers (heal mode, opt-in):** *Hammer of Wrath*, *Exorcism* and *Consecration* can take a press that nothing else wanted — they sit **last**, below the healing, the seal, the judgement, the splash and the Holy Shock reload. A **Stop below** slider (default 40%) halts all of them once mana matters, because a spare press is not spare mana. Consecration keeps its own switch since it costs real mana and makes threat on everything standing in it. None of the three is tied to the Tank/DPS spell toggles.
- **Consecration can wait for a crowd:** An **Only with this many enemies** slider (0–5, off by default) holds it until that many enemies are actually standing in it, with the radius read from the spell's own tooltip. 1.12 has no API for this, so the count comes from the **nameplates the client is drawing** — SuperWoW turns each one into a unit that can be asked its distance. With nameplates off there is nothing to enumerate, and that is treated as *unknown* rather than as zero, so Consecration still goes out: a capability that cannot answer never switches an ability off silently. It counts what you can see and is not a radar. A mob whose nameplate was on screen in the last few seconds stays counted while it is in range, so one that walks behind you still counts; a mob that was never on screen does not. The same count drives every class's AoE decisions.
- **Consecration only while standing still:** On every tab, on by default. When you are moving the mobs usually are too, so the patch lands on ground everybody is about to leave. It waits for a short **dwell** rather than the instant you stop — stopping is not the same as staying. Turn it off for casting on cooldown regardless, which suits a tank who repositions constantly.
- **Repentance learns which spell it is getting:** it is two abilities under one name — a 6s crowd control where it lands, and 20 seconds of holy damage on every enemy melee swing where the target is **immune** to that control, which bosses generally are. Which one a creature gives cannot be known in advance, so it is learned once per creature type and remembered between sessions. Immune: cast on cooldown, it is a damage cooldown there. Not immune: only to interrupt a cast, since any damage breaks the control instantly in a group. The single probing cast is spent only on elites, bosses or a measurably long-lived target — the damage pays out over 20 seconds of swings, which a mob dying in five cannot do. A verdict is recorded **only when the cooldown actually started**, since that is the proof the cast resolved; a resist voids the probe rather than answering it.
- **Talent slot binding:** Every spec tab ends with a **Talent slot** row — four numbered buttons, one lit. Bind a tab to a slot of the *Goblin Brainwashing Device* and activating that specialization switches the rotation to that tab by itself; press the number again to unbind. The **profile and the tab** are stored together, so it works whether you keep a separate profile per spec or one profile with four tabs. The slot is read from the device's own gossip text (*"Activate 2nd Specialization"*) — the same source ItemRack uses, hooked in a chained way so both addons keep working — with a fallback to the spec-naming addon's names for renamed specs, and *"Save …"* deliberately ignored since it changes nothing about what you are wearing. Each confirmed switch also **learns that slot's talent build**, so a login is recognised with no dialogue involved. An unrecognised build does nothing rather than guess. `/sbr gobbo` shows the bindings and the hook's state.
- **Solofarming (its own tab):** For the Holy/Protection hybrid that keeps itself alive while killing several things at once. Not a fourth rotation — the melee chain with two steps folded in ahead of the damage, because both are what let a paladin stand in the middle of four mobs. **Self-healing is its own engine, by time rather than by size:** *Holy Shock* first (instant, whenever it is off cooldown under its line), *Holy Light* under its line when the Shock is on cooldown, *Flash of Light* only when switched on — in defensive gear it barely moves the bar. A cast-time heal that would cover under a fifth of the deficit is skipped and the press goes back to fighting. **Seal of Wisdom is re-cast ahead of the heal**, and **Judge the seals** (off here by default) keeps the seals as buffs on you: the pack does not live long enough for a judgement to pay back. Under the bubble the healing is Holy Light. **Holy Shield is kept up** rather than used on cooldown: the block chance is the survival and the blocks are their own damage. And **the strikes stop being a damage source** — *Holy Strike*'s returns to you are halved and both strikes share one cooldown, so spending it on anything but bringing *Holy Shock* back costs the self-heal it would have bought. The damage comes from *Consecration*, the aura proc and your blocks.
- **Emergency buttons:** below a health share you choose, everything stops — but only **in combat**, since a low bar between pulls is lunch and not an emergency. *Divine Shield* on the DPS and Solofarming tabs, *Lay on Hands* on Tank and DPS. The tank tab deliberately does **not** offer the bubble: it drops every point of threat, so the emergency that saves the tank hands the pull to somebody who cannot survive it. Where both are set the shield goes first — five minutes is a far cheaper cooldown than an hour — and *Lay on Hands* is never used **on top of** a bubble, where there is nothing to heal against. **Under the bubble, heal to** spends those ten immune seconds getting your health back instead of fighting on with the bar you went in with: no damage means no pushback and no dying mid-cast, which is the only completely safe casting time a paladin gets. The top-up takes the smallest rank that covers what is left to the goal, not a string of rank 1 casts. **A cast in flight is stopped the moment an emergency line is crossed**, rather than the emergency waiting behind a heal that every hit pushes further back.
- **Hammer of Wrath leads the execute.** Out of melee reach it fires immediately and stays priority one. In melee it waits for *Judgement of the Crusader* **and three stacks of Zeal**, which shorten the cast — in melee that is the difference between the cast landing and the mob dying under it — and takes the detour to apply the judgement **only** when the measured time to kill exceeds the setup — Judgement's remaining cooldown, three global cooldowns and the hammer's own cast, counted honestly. The judgement lasts ten seconds, so on a normal mob that arithmetic never closes; the path is for elites by construction.
- **Buffs before the pull:** the seal and *Holy Shield* go up while you are still running in, with nothing targeted. *Holy Shield* is free to pre-cast rather than merely useful — its cooldown equals its duration, so arriving inside the ten seconds finds it up and arriving later finds the cooldown expired with it.

> **Heal-mode note:** The per-rank heal values and the talent modifiers are best-effort approximations tuned for Turtle, and live in one table at the top of `Class_Paladin.lua` — if downranking picks a rank that over- or under-heals, that is where to adjust. Targeted healing relies on SuperWoW's unit-argument `CastSpellByName`, so it heals the hurt member without dropping your attack target; worth a quick in-party sanity check on 1.18.1.
</details>

<details>
<summary><b>⚔️ Warrior</b> — roleless Arms / Fury / Protection, stance- and rage-aware</summary>

A roleless, toggle-driven engine covering Arms, Fury, and Protection from early leveling through endgame raiding. Rather than locking to a spec, you enable the abilities you have and the priority degrades gracefully as you learn them:
- **All-Spec Roleless Design:** One profile schema serves every spec via simple toggles. Abilities you have not learned yet are skipped automatically and flagged as *(not learned)* in the panel, so the same setup keeps working as you level.
- **Stance & Rage Aware Casting:** A warrior-specific gate verifies rage, stance, and cooldown *before* committing to a cast, so a stance- or rage-locked ability can never stall the priority chain. Stance rules follow vanilla 1.12 and stay conservative if Turtle relaxes them.
- **Reactive Proc Windows:** Reads the combat log for target dodges and your own block/dodge/parry to open short windows for *Overpower* (Battle Stance) and *Revenge* (Defensive Stance), mirroring the Rogue's Riposte tracker. A **partial block is not a miss** — it still lands, with the blocked amount as a trailer on the damage line — so the tracker reads both the hit and the miss events, and covers player attackers as well as creatures. The trigger words are compiled from the client's own strings, so it works on any locale. Until the log has produced a trigger even once, *Revenge* is tried on its own cooldown rather than held back on silence.
- **Optional Stance Dancing:** An experimental opt-in that auto-swaps to Battle Stance for *Overpower*, then drifts back to your configured home stance, throttled by a swap cooldown to prevent thrashing.
- **Smart Rage Dump:** Queues *Heroic Strike* (or *Cleave* in AoE mode) onto your next swing only above a configurable rage floor, and suppresses it during the *Execute* phase so surplus rage funnels into *Execute*.
- **Cooldown Automation:** *Death Wish*, *Recklessness*, and *Berserker Rage* fire on cooldown, only on Elite/Boss targets, or fully manually — the same three-state model as the other classes — and *Berserker Rage* also answers a fear on its own. *Bloodrage* is a pure rage top-up: it fires whenever rage is under a floor you set and health is over a floor you set (it costs 5% health), before the pull and mid-fight alike. *Sweeping Strikes* is reached from a Berserker home stance by a dance to Battle (Tactical Mastery 5/5).
- **Threat Toolkit:** Maintains *Sunder Armor* up to a chosen stack count and weaves *Shield Slam*, *Revenge*, and *Shield Block* upkeep for Protection tanking.
- **Shout Upkeep:** *Battle Shout* (on by default) is kept up as the party attack-power buff — refreshed only when it's missing or about to expire and placed **below your strikes**, so it costs a global cooldown only about once every two minutes and never delays a strike. *Demoralizing Shout* (off by default) keeps the enemy attack-power reduction on your target for tanking, re-applied only when it drops. Both yield during *Execute* and are rage-gated.
- **Concussion Blow (opt-in):** The Protection talent, off by default and inert until talented. It costs **no rage and generates 10**, is instant on a 20s cooldown, stuns for 3s and ignores armor — free threat that funds your next *Shield Slam*. It currently sits just below your spec's primary strike, the conservative placement; being free, there is a case for putting it higher, and that is a change waiting on somebody who tanks.
- **Slam knows when to wait:** It yields while a primary strike (*Mortal Strike*, *Bloodthirst*, *Shield Slam*, *Whirlwind*) is off cooldown and only short of rage — Slam is the cheapest ability in the list and used to take those presses — and it stands down when its cast would run past your next white swing. Turtle's Slam is a **2.5s** cast, 1.9s with *Improved Slam*, so against a slow two-hander that second gate is tight by nature. The swing timer behind it is anchored on SuperWoW's own auto-attack event where that is available, which is a cleaner timestamp than the combat-log line carrying the same fact.
- **Cancel Slam for Execute (on by default):** A Slam still casting when *Execute* comes up is interrupted, so the press lands the Execute instead of waiting the cast out. Only once Execute could actually go out: Slam starts the global cooldown when the cast starts and the cast is longer than the cooldown, so cancelling any earlier would throw the Slam away without gaining anything.
- **Whirlwind leads in AoE:** Checked ahead of the primary strike while `/sbr aoe` is on, since it hits everything in range where *Mortal Strike* hits one. The single-target rage dump keeps its usual place; *Rend* and *Sunder Armor* stand down in AoE. **Auto AoE** (off by default) flips the switch from the drawn enemy count in Whirlwind range (slider, default 2; needs nameplates), `/sbr aoe` overrides it press by press and `/sbr run single|aoe` outranks both. **Respect CC** (on) stands AoE down while a Polymorph, Freezing Trap or Sap is on any enemy in the pack — the pack is read through ClassicAPI, without it only your target counts.
- **Overpower learns its own window:** The reactive window starts when the combat log tells us the target dodged, which is later than the dodge itself — so its tail used to fire into a window the server had already closed. When the client refuses an Overpower, the window shortens to just under the age of that attempt. It only ever shrinks, and never below a floor.
- **Optional Master Strike:** The Arms talent *Master Strike* is available as an opt-in toggle (off by default, since it's mainly a PvP pick). Enabled, it fires on cooldown from a slot **directly below your spec's primary strike**, so it fills the gaps while *Mortal Strike* / *Bloodthirst* / *Shield Slam* are cooling down and never delays them. It appears once talented and shows *(not learned)* until then.
- **Thunder Clap** goes out only with at least your auto-AoE number of enemies within its radius (or the target in melee range when nameplates give no count), so never during a Charge; **skip if the target has it** is optional. **Hamstring (slow)** (off by default) keeps the slow on the target for runners and PvP. The Warrior module is maintained with Dio, who plays one.
- **Leveling Toggles (off by default):** *Charge* opens a pull from range in Battle Stance — self-limiting, since the client blocks it once you're in combat, so it only ever fires on the initial gap-close. *Rend* keeps its bleed up in Battle or Defensive Stance and yields during *Execute* so rage funnels there instead. Neither toggle is meant for endgame play.
- **Reliable Auto-Attack:** If *Attack* isn't placed on an action bar, the addon falls back to starting the swing directly, so melee always engages without a manual `/startattack`. After a **disarm** the swing is restarted once on the first press after the weapon returns (all melee classes). **Interrupts** have their own section: *Pummel* / *Shield Bash* on a casting target, a **min cast time** so short filler casts keep the kick for the big heal, a **second-half wait** so the kick lands late in the cast, a **heal-only** filter with an inclusion list (`/sbr spell healonly`), and — with SuperWoW — a kick at a casting enemy in melee range that is *not* your target, without changing it. A running *Slam* is cancelled for a kick or an AoE ability, Slam is not started in AoE, and Whirlwind in AoE waits for two enemies in its radius. *Execute* is gated at its real 15 rage (13 / 10 with Improved Execute); *Bloodrage* costs health here (5%) and is held below a configurable health floor, 25% by default.
</details>

<details>
<summary><b>🥷 Rogue</b> — combo-point economy and finisher priority</summary>

A refined evolution of the *ExAutoRogue* logic focused on efficient combo point generation and finishing priority:
- **Adaptive Combo Builders:** Automatically chooses your highest efficiency spec builder (*Noxious Assault* if known, falling back to *Sinister Strike*), or allows you to force a fixed weapon builder via a profile dropdown.
- **Finisher Hysteresis Engine:** Dynamically tracks *Slice and Dice* and *Envenom* buffs and refreshes them as they run low, with a **Refresh when under** window (seconds of remaining time) deciding how early.
- **Spend at most (combo-point ceiling):** Only the *duration* of those two buffs scales with combo points, and duration past the end of the fight is thrown away. Measured over 28 dungeon pulls, a fight runs about 20 seconds, the gap to the next one about 20 more, and the buff carries into the next pull for **0.0s**. Set this to **1** and the buffs are only ever refreshed with the single point *Ruthlessness* hands back, with every surplus point going into *Eviscerate* instead — in play that put 83 of 88 refreshes at one combo point and none at four or five. Leave it at **5 (off)** for raids, where the buff runs its full length. If energy is short the press is *held* rather than spent on an expensive refresh, with the buff itself as the valve: once it has actually dropped, it is refreshed at whatever is on hand.
- **Reactionary Counters:** *Riposte* inside the parry window and *Surprise Attack* inside the dodge window, each only while off its own cooldown; the window closes once the ability is used. Both sit with *Ghostly Strike on cooldown* in the **Extra attacks** section, shown on the Assassination, Combat and Subtlety tabs, so a build with talents from more than one tree can switch them on.
- **Cooldown Automation:** Integrates *Adrenaline Rush* and *Blade Flurry* seamlessly, prioritizing them against Elite or Boss targets.
- **Spec tabs (Starter · Assassination · Combat · Subtlety):** The panel is split by spec, and every tab keeps **its own settings** — a switch flipped on one tab stays on that tab. The Subtlety tab also selects the Subtlety rotation below; the others share the Assassination/Combat engine.
- **Subtlety — the raid rotation (v1.2.35):** Written to what an experienced Subtlety rogue plays and matched against logs line by line: Garrote, Hemorrhage to five, **Expose Armor**, Slice and Dice with the returned point, Hemorrhage to five, **Rupture** for Taste for Blood, Slice and Dice, then the burst — **Mark for Death, Vanish, Garrote, Shadow of Death**, **Preparation**, and the burst again — and Expose Armor, Slice and Dice, Rupture and the sigil on cooldown around it. **Expose Armor is kept up**: its time left is read off the target (ClassicAPI) or counted from the last cast, it is re-applied under the **Expose Armor refresh under** slider, the five points are reserved for it in time (from the energy pooled and the fight's measured income), and a missed cast is recognised and re-done; **Expose Armor only if the target lives** (off by default) leaves it - and the points reserved for it - off trash the time-to-kill estimate says dies sooner, so Rupture, the Mark, the sigil and Preparation keep their turn there. Nothing is sent into the global cooldown. Five points never idle at full energy: Eviscerate, an early Rupture, or a Hemorrhage take them. Switches: *Garrote from stealth*, *Vanish into the burst*, *Eviscerate when nothing is due*; `/sbr new <name> subtlety` makes a profile with all of it set. Garrote is skipped on Mechanical and Elemental targets and on any mob the immunity table remembers as bleed-immune (`/sbr immune`); Hemorrhage opens there. Needs Flash Powder for Vanish; Thistle Tea stays manual.
  > ⚠️ **Untested.** Neither maintainer plays Subtlety — every existing profile is Assassination, which is the spec the rotation was measured on. The Subtlety path is written from `docs/rotations.md` and has had **no in-game verification**. Treat it as a first draft: check it with `/sbr trace` before trusting it in a raid, and report what it actually does.
- **Execute Low-HP Targets (opt-in, off by default):** Below a configurable health threshold (default 10%), *Eviscerate* fires with whatever combo points are on hand rather than waiting for your normal threshold. Two optional conditions narrow it: **Use from** sets a combo-point floor (unspent points cost nothing when the target dies with them, while a 1-point *Eviscerate* costs a full finisher's energy for less damage than the builder it displaces), and **Skip if alive past** cancels the dump when the target is measurably going to outlive that many seconds — an elite parked at 8% no longer collects weak finishers. Applies on the Subtlety tab as well, ahead of Expose Armor. **Rupture — Only if the target lives** (off by default) skips Rupture on a target the time-to-kill estimate says dies sooner than the slider; the points go into *Eviscerate* instead — for raid trash. Adds `hp=`, `en=`, `ttk=`, `exec=` and `cap=` fields to `/sbr trace`.
- **Energy-aware Cold Blood:** *Cold Blood* is free and off the global cooldown, so it always "succeeds" — but the *Eviscerate* behind it does not, and one that fails for want of energy leaves a three-minute cooldown to be eaten by the next builder. It is now only armed when the finisher can actually be paid for. Costs are read from the spellbook tooltip, so talents and server rebalances are accounted for automatically.
- **Poison Quick Bar:** Poison control lives in the **Poisons** section of the panel and the movable Quick Bar (part of the [upkeep monitors](#what-it-does)) — up to four presets, left-click for main hand, right-click for off hand, each button showing charge and time-remaining bars. Enter just the poison *type* (e.g. "Instant Poison", **no rank**) and whatever rank is in your bags is applied. A poison does not fade, it is *used up*, so the rebuff button warns before that happens: at **five charges or fewer** it turns yellow, blinks slowly and shows the count, and clicking it tops the weapon up. Once the poison is gone it turns red.
</details>

<details>
<summary><b>🏹 Hunter</b> — Beast Mastery / Marksmanship / Survival tabs, reworked for Turtle's Survival</summary>

Reworked for Turtle WoW 1.18.1's hunter changes. The panel has a tab per spec — **Beast Mastery**, **Marksmanship**, **Survival** — each with its own settings over a shared base, and the active tab is the spec the rotation plays (`/sbr spec bm|mm|survival`). Every attack switch has a **SINGLE** and an **AOE** column; `/sbr run single` and `/sbr run aoe` pick the column per press, a bare `/sbr` follows the profile's AoE toggle.

* **Debuff upkeep trusts the target, not a timer:** *Hunter's Mark* and the stings are decided by reading the debuff off the target through two independent detections. The reapply throttle underneath only covers the beat between sending a cast and the debuff appearing — and once a debuff has been read back even once, that read is the authority, so a shot that missed is retried on the next press instead of after its full duration. Where nothing can be read (no SuperWoW, no matching icon) the duration remains the fallback, because there the timer is the whole knowledge. A cast the client **refuses** — out of range, no line of sight, target not in front — no longer counts as a cast either, which for a hunter matters at the opener: Mark reaches 100 yards and Serpent Sting 35.
* **Switch attacks by distance:** On by default per spec. The spec sets the default range (the two shooting specs at range, Survival in melee) and distance overrides it press by press (a short stickiness stops it flickering at the boundary): a shooting spec that has been closed on uses its *Melee, when closed on* set, a Survival hunter kept at range uses *Ranged, when out of reach*.
* **Ranged (BM / MM):** Built around the **Auto Shot** backbone with **Steady Shot** (baseline at 20) woven 1:1 after each shot — gated on the exact Auto Shot timing from SuperWoW's `UNIT_CASTEVENT` (interval fallback) so mashing never clips or starves it. A missing **sting** goes out ahead of Steady Shot (instant, it clips nothing); *Multi-Shot* and *Arcane Shot* are **fillers**: they go out only where the press is not Steady Shot's and their global cooldown still lets the next Steady Shot finish before the Auto Shot after it, so they never break the weave - without Steady Shot in the rotation there is no weave to protect and they go whenever ready. With a fast bow that window is small, so the fillers appear rarely; a slow weapon (2.8 s or more, better 3 s+) leaves room for them. *Arcane Shot* as a filler also waits for the **Arcane Shot above mana** line (default 50%, 0 = always); moving, out of Auto Shot range and as a finisher it ignores it. **Mark / Sting only if the target lives** (off by default) skips both on trash the time-to-kill estimate says dies sooner. **Smart single/AoE** (off by default) lets the single macro switch to the AoE column by itself from N enemies on the nameplates. Auto Shot is kept *running* and now **self-unsticks**: if a shot is detected to have stalled it is restarted automatically, instead of needing a manual target swap. Starting Auto Shot is its own press, so it no longer blocks a same-press **Hunter's Mark** or **Sting**.
* **Aimed Shot and Lock and Load (MM):** the rotation fires *Aimed Shot* the instant **Lock and Load** procs (a crit from Steady/Aimed/Arcane that resets Aimed Shot, drops its cast time and makes it cleave a line). The **Marksmanship tab** also casts it **on its cooldown**, right behind the Steady Shot weave and ahead of the fillers, but not on a target measured to die within 5 seconds; *Aimed only on Lock and Load* switches that off. The hard cast delays the next Auto Shot. The MM tab's defaults follow the Marksmanship rotation: Multi-Shot for packs only, no Volley mid-fight.
* **Experimental Ammunition (MM talent):** each Aimed Shot leaves one ammunition effect on you. With **Enchanted Ammunition** up, the next *Arcane Shot* deals double damage, so it goes out ahead of Multi-Shot and at any mana, still only where it leaves room for the next Steady Shot. With the talent, *Arcane Shot* is not used as a plain filler at all (except while moving, out of Auto Shot range, or as a finisher). Explosive Ammunition is covered by Multi-Shot leading packs; Poisonous Ammunition is not chased. The trace shows `ammo=`.
* **Melee (Survival / BM-melee):** Keeps **Aspect of the Wolf** up, starts melee swings, and runs the priority **Mongoose Bite** (reactively in the window after you dodge) → **Lacerate** (on its cooldown, after a crit) → **Raptor Strike** on cooldown → optional *Wing Clip*. Under `/sbr aoe` it leads with **Carve** (the Survival cone cleave, up to 5 targets). **Lacerate** is only usable after a critical strike of yours: it is read off its action button (the crit lines are the fallback), and **Lacerate before Mongoose Bite** puts it first for strong gear. Traps: *Immolation Trap* on a single press, *Explosive Trap* on an AoE press — in combat only with the *Untamed Trapper* talent, the client refuses them otherwise. While you are silenced, or for 2 seconds after the client refused a trap, the trap is skipped and the melee abilities go on. The mana-aspect swap to *Viper* works here too — a mana-heavy melee hunter drops to Viper at your lower threshold and swaps back to Wolf at your upper one.
* **Range-Correct Upkeep:** **Hunter's Mark** leads the whole rotation — it is the first thing the hunter does to a target, ahead of even aspect upkeep, and nothing else is cast until it is on. It costs a press only *once* per target, so the aspect follows immediately after. Maintained in *both* modes (a universal damage-amp debuff). A **Sting** (*Serpent*, *Scorpid*, *Viper*, the smart **Viper > Serpent** mode, or none — panel or `/sbr sting`) is a ranged shot, gated on *actual distance*: it lands on the pull while the target is still out of melee — so even a pure **melee** hunter opens with **Hunter's Mark + Serpent Sting** — and then stops once you close in. Both are applied once per target and refreshed exactly when they fall off (SuperWoW spell-id detection). Stings are Poison-school, so they **auto-skip poison-immune mobs** — *Mechanicals* and *Elementals* are skipped by creature type (no wasted cast), and immune *Undead* / bosses are learned after a single cast and remembered by mob name in the account-wide immunity table (`/sbr immune`).
* **Smart Sting (`Viper > Serpent`):** One sting setting that reads the target — *Viper Sting* against anything with a mana bar (draining casters), *Serpent Sting* for everything else. Pick it in the panel or with `/sbr sting smart`.
* **Targeting:** The Hunter follows the targeting mode you set (auto, assist or manual), like every other class. With *auto* it takes the nearest enemy whenever it has none — set *manual* if you want to pick every target yourself.
* **Aspect Management:** Keeps your combat aspect (Hawk ranged / Wolf melee) up, and can **swap to Aspect of the Viper** when mana runs low, swapping back once you've recovered. Both edges are **your own sliders** — *Viper below* (e.g. 20%) and *Back to combat at* (e.g. 70%) — so you choose how deep the drain goes and how full you refill before returning to DPS. A guard keeps the upper value above the lower one so the aspect can never flap between the two. Viper is learned at **level 56** on Turtle; until then the swap row is greyed out, because no other aspect returns mana. Switching **Combat aspect** off stops the rotation touching your aspect at all — that is how you run one it has no use for, such as *Aspect of the Beast*, and keep it.
* **Pet Support:** Pet attack, *Mend Pet* below a health slider, **Kill Command** (only usable after *you* land a critical strike on the target — read off its lit action button, with the crit lines on the current target as the fallback, sent off the global cooldown and never during a cast), **Bestial Wrath** on its own switch — it grants the pet *Scent of Blood* for 18 seconds, that talent's own +40% pet damage proc, so it is skipped entirely without a live pet, and an optional **Smart Pet Taunt** — when the mob peels onto you, the pet's *Growl* is sent to grab it back (off by default; leave it off for melee-weave builds where you want the aggro).
* **AoE & Cooldowns:** *Multi-Shot* leads on an AoE press, then *Volley* wherever its column is on. Volley lands **under the mouse** and is only sent while the mouse rests on an enemy — hold it on the feet of the pack when pressing (see *Ground-targeted spells* under [A few honest notes](#a-few-honest-notes)). *Rapid Fire* (ranged only) and *Bestial Wrath* (Beast Mastery) automate on the usual three-state model — always, elite/boss only, or off. **Trinket 1 / Trinket 2 with cooldowns** (off by default) use the trinket in that slot together with them whenever its own cooldown is ready — for an attack power or haste trinket such as *Devilsaur Eye*; a trinket without a *Use:* effect is greyed out, and none is used on a target about to die. Switch on only what belongs in the fight: many usable trinkets are no damage buff at all.

> **Verification note:** *Kill Command* and **Lock and Load** are confirmed against the client's own talent data. The mana aspect is *Aspect of the Viper* and nothing else: *Aspect of the Beast* was listed here as a second guess and is a different spell entirely — it makes you untrackable and returns no mana — which from level 32 made it the aspect the rotation reached for whenever mana ran low. The distance switch uses `CheckInteractDistance` (~10yd) as its melee proxy; `/sbr trace` shows the spec and the branch taken as `spec=bm/ranged` or `spec=surv/melee`.
</details>

<details>
<summary><b>⚡ Shaman</b> — Enhancement / Elemental / Tank / Restoration, with totem upkeep</summary>

* **Weapon imbue (all four specs):** Two independent routes to keep a main-hand imbue up —
  let the rotation apply it automatically out of combat, or take a **click-to-cast rebuff
  button** when it drops and decide yourself. The button is the only one that covers an imbue
  lapsing *mid-fight*. Available to Elemental and Restoration too, not just the melee specs.
  Main hand only — off-hand application is a fragile weapon-click flow.

Enhancement, Elemental, Tank, and **Restoration** (group healer) in one mode-adaptive engine — working from level 1:

* **Mode-Adaptive Rotation:** Pick **Enhancement** (melee: auto-attack, Stormstrike, Lightning Strike, a shock, with a Lightning Bolt weave), **Elemental** (caster: Flame Shock + Lightning Bolt building Electrify), **Tank** (Earth Shock threat, Stormstrike, Lightning Strike, optional Earthshaker Slam taunt), or **Restoration** (group healer — see below) — panel dropdown or `/sbr mode enhancement|elemental|tank|resto`.
* **Restoration (Group Healer):** A `resto` mode turns the Shaman into a party/raid healer that runs **with no enemy targeted** (so it works at range) and heals via SuperWoW's unit-argument cast without dropping your current target. It picks the most-hurt *reachable* member and **downranks Healing Wave** to the size of the deficit for mana efficiency (counting its own in-flight heal so it never double-stacks). **Count damage during the cast** (off by default) adds the damage the target took over the last 3 seconds, carried over the cast time, so a fitting mid rank goes out at once instead of a rank 1 that is outrun and then the top rank. Shaman healing is all direct — no HoTs — so the kit fires by priority: *Mana Tide Totem* when low on mana, **Nature's Swiftness-equivalent → instant Healing Wave** for emergencies, **Lesser Healing Wave** for a fast single-target save (which wins over AoE), *Chain Heal* when several are hurt, then downranked *Healing Wave* as the fill. During lulls it keeps **Water Shield** up and maintains the full totem set. It can also optionally **weave damage** in that downtime — *Lightning Bolt*, toggled with `/sbr weave` (off by default, enemy-targeted and mana-gated so it never starves heals). **Dispelling** is a section of its own: *Cure Poison* and *Cure Disease* are used on whoever is afflicted, and a **Cure first above** slider sets the crossover — above it the affliction outranks the missing health, below it the heal wins. Off by default. A **heal priority list** orders who gets the cast on a near tie, and the same list decides who is dispelled first.
* **Works from Level 1:** A fresh shaman only has *Lightning Bolt* and melee, so the Lightning Bolt filler carries the early levels and everything else — shocks, shields, Stormstrike, Lightning Strike, totems — switches itself on through `KnowsSpell` as it's trained.
* **Talent Automation:** *Stormstrike* and *Lightning Strike* are talent abilities that appear in the spellbook when talented, so they're auto-included when learned (Stormstrike's Nature self-buff is followed by a shock to consume it). *Elemental Focus* grants **no spell** — it's a passive crit proc (Clearcasting, 60% cheaper next spell) — so Aegis reads the **talent tree** to detect it and surface the proc, the same approach used for the Warlock's Nightfall.
* **Shield & Shock:** Keeps your chosen shield up (*Lightning* for damage/threat, *Water* for mana) and casts one shock on the shared cooldown — *Flame Shock* maintained as a DoT, *Earth/Frost* on cooldown. Switch with `/sbr shield` and `/sbr shock`.
* **Weapon Imbue Upkeep (opt-in, all four specs):** The *Weapon imbue* section keeps a **main-hand** imbue up (*Rockbiter / Flametongue / Frostbrand / Windfury*), and offers two independent routes — use either, or both. **Maintain imbue (automatic)** lets the rotation cast it for you: only when the weapon is bare and you are **out of combat** (or on approach); **in combat** it holds off unless *Apply in combat* is on (that costs a global cooldown), otherwise it just reminds you. **Rebuff button (manual)** puts a click-to-cast button on screen the moment the imbue is gone — nothing fires without your click, and it is the only route that covers an imbue lapsing *mid-fight*. While the button is on, the chat reminder is suppressed. Not restricted to the melee specs: an Elemental or Restoration shaman still swings between casts, and Rockbiter's threat matters to a healer holding aggro. Off by default; main-hand only for now.
* **Totems (every spec) & Cooldowns:** A shared **Totems** section maintains a full four-element set — Water, Earth, Fire, Air pickers, each with sensible per-spec defaults (Enhancement: Windfury / Searing / Strength / Mana Spring; Elemental: Grace of Air / Searing / Mana Spring; Tank: Stoneskin / Grounding / Mana Spring) — during a lull in **every** mode, not just Restoration. Where a totem grants an aura, **that aura is what's watched**, not a clock: a totem stays where you dropped it, so walking out of its radius silently ends the benefit long before the duration does — and the same read also catches a totem destroyed or recalled for mana. Totems that grant no aura (*Searing*, *Magma*, *Fire Nova*, *Grounding*) keep a timer, one **per totem** rather than a blanket number, since the fire slot alone spans 20s to 120s. An optional **AoE fire pair** takes over the fire slot for pull-clearing: *Fire Nova Totem* every time its cooldown is up, *Magma Totem* in between — they share one slot in game, so Magma is held back while a Nova is still standing. *Elemental Mastery* and self-*Bloodlust* round out the cooldowns.

> **Verification note:** Buff/proc names are best-effort — confirm the **Clearcasting** proc, the **Stormstrike** self-buff, and the **Searing Totem** / **Earthshaker Slam** spell names in-game with `/sbr talents` and `/sbr debug` if anything isn't firing. For **Restoration**, the same applies to the **Nature's Swiftness-equivalent** (tries `Nature's Swiftness`, then `Ancestral Swiftness`), **Mana Tide Totem**, and the **totem names** in the picker tables — and the heal rank values are vanilla baselines. The **totem aura names** are vanilla baselines too: a wrong one is self-correcting (the totem falls back to its timer rather than being re-dropped forever), but it does cost you the range/destruction detection for that totem, so it is worth checking with `/sbr debug`.
</details>

<details>
<summary><b>🐾 Druid</b> — Cat / Bear / Balance / Restoration, form-adaptive</summary>

Cat (DPS), Bear (Tank), Balance (Caster/Moonkin), and **Restoration** (group healer) in one form-adaptive engine — working from level 1:

* **Form-Adaptive Rotation:** Each press follows the form you are actually in — Cat Form runs the DPS rotation, Bear/Dire Bear runs the tank rotation, Moonkin (or a *Caster/Moonkin* preference) runs the Balance rotation, and caster form shifts you into your profile's preferred form (panel dropdown or `/sbr form cat|bear|caster`). One profile, one macro, every job.
* **Level 1 and Up:** Before any combat form is learned (Bear at 10, Cat at 20), the caster rotation carries the character — Moonfire upkeep plus Wrath is exactly the right early-leveling loop — and the profile grows into its form automatically the moment it is trained.
* **Somebody else's DoT is not yours:** Grouped with a second druid, *Moonfire* and *Insect Swarm* are per caster, so both copies sit on the target at once. The addon now keeps its own when it reads that list, and a copy it can only see as somebody else's no longer answers for yours — it falls back to your own cast record. Without this a druid beside another druid applied its dots on every press and never reached a nuke, recovering only when the other player's copy expired. The same rule now covers two hunters stinging one target, two warlocks, and two shamans.
* **Balance / Eclipse Weaving:** Keeps *Moonfire* and *Insect Swarm* up, then chain-casts your primary nuke (Wrath or Starfire) to fish for **Eclipse** procs and swaps to the empowered opposite nuke the instant one fires. Nukes are queued through SuperWoW, so spamming never clips a cast. Entering Moonkin (when learned) is automatic for the mana discount. **Hurricane at the mouse (AoE)** (off by default) channels *Hurricane* ahead of the nukes on an AoE press or with the AoE toggle — under the mouse, only while the mouse rests on an enemy; presses during the channel do nothing.
* **Restoration (Group Healer):** A `resto` spec turns the Druid into a party/raid healer that runs **with no enemy targeted** and heals via SuperWoW's unit-argument cast without dropping your current target. It picks the most-hurt *reachable* member and **downranks Healing Touch** to the size of the deficit (counting its own in-flight heal, with `+healing` factored through *Gift of Nature*). The kit fires by priority: *Innervate* when low on mana, **Nature's Swiftness → instant max Healing Touch** for a target in real trouble, *Swiftmend* for a no-cast top-up off your own Rejuv/Regrowth, *Regrowth* for a big single-target burst, *Rejuvenation* kept rolling at its best affordable rank, and optional *Wild Growth* (AoE) and *Lifebloom*. When the group is topped it can optionally **weave damage** — *Moonfire* + *Wrath*, toggled with `/sbr weave`. Select it with `/sbr form resto` (or `/sbr new <name> tree` for a ready-made profile). *(Heals in caster form — the rotation drops any active shapeshift first; **Tree of Life auto-shift is off for now**, pending its 1.18.1 cast rules.)* **Dispelling** is a section of its own: *Abolish/Cure Poison* and *Remove Curse*, with a **Cure first above** slider that sets the crossover between curing and healing. Off by default. A **heal priority list** orders who gets the cast on a near tie, and the same list decides who is dispelled first.
* **Defensive Bear (HP Management):** Optional hysteresis safety net — drop below your low threshold (default 35%) and the rotation forces Bear Form from **any** form, fires *Frenzied Regeneration* on cooldown, and keeps tanking behind bear armor; climb back over your high threshold (default 70%) and it releases you to your preferred form. Off by default and inert until Bear Form is learned.
* **Three Cat Styles:** *Automatic* picks between the two below per target, asking two questions in order — can this thing bleed at all, and is it going to live long enough for the bleeds to pay for themselves. Shred has the stronger opener and is the answer for anything immune or dying quickly; bleeds pull ahead on a long fight, largely because every tick returns energy. The crossover is a slider (**Bleed above**, default 20s), read from the time-to-kill estimate with elite/boss standing in when that cannot be measured. Bleed immunity is asked *separately* from the boss flag: one says how long a fight lasts, the other whether the target can bleed at all.
* **Costs come from your spellbook, not a table:** Energy and mana costs are read from the client's own tooltip, so a talent discount is picked up by itself — *Improved Shred* at 2/2 makes Shred 48 rather than 60, and the same holds for every other cat and bear ability with a talent behind it.
* **Clearcasting is spent on Shred:** An *Omen of Clarity* proc makes the next ability free, and in cat that means a free Shred — full direct damage for no energy, with the bleeds still ticking and feeding energy back. It overrides the style's normal builder in **either** style, and the rotation never powershifts while a free Shred is available. Still positional: a proc you cannot use from where you stand falls back to the normal builder.
* **Two Turtle Cat Styles:** *Claw & Bleed* keeps *Rake* and *Rip* rolling and builds with *Claw* (pairs with bleed-energy talents like *Ancient Brutality*); *Shred & Powershift* builds with *Shred* and finishes with *Ferocious Bite* for bleed-immune bosses (MC/BWL). Swap mid-fight with `/sbr style bleed|shred`.
* **Smart Finishers:** At your combo threshold the bleed style applies *Rip* if it is not ticking and spends *Ferocious Bite* while it is — combo points are never dumped into a redundant bleed.
* **Powershifting (opt-in):** In the Shred style, when energy bottoms out below your slider the rotation shifts to caster and straight back into Cat for a fresh energy bar — and **never while Tiger's Fury is active**, so the buff is not thrown away.
* **Stealth Opener & Upkeep:** Opens from *Prowl* with *Ravage* (auto, if known) or *Pounce*, and keeps *Faerie Fire (Feral)* and *Tiger's Fury* running.
* **Positional Fallback:** *Shred* and *Ravage* are refused from anywhere but behind the target, and a refused press is a wasted one — so *Shred* falls back to *Claw* and *Ravage* to *Pounce* when we are **demonstrably** not behind. Facing needs UnitXP_SP3; without it the test answers *cannot tell* and both are used exactly as before.
* **Learned Bleed Immunity:** *Rip* and *Rake* are not retried forever on a target that cannot bleed. The creature-type test covers the two always-immune types and only in English; the combat log covers the rest, filed by mob name in the account-wide immunity table (`/sbr immune`) and remembered between sessions and characters.
* **Bear Tanking:** *Faerie Fire (Feral)* as the **ranged opener** (instant, 30yd), optional **Growl** taunt that grabs threat on the pull and whenever the target stops attacking you, *Demoralizing Roar* upkeep, *Maul* as the rage dump, *Swipe* leading under `/sbr aoe`, and optional *Enrage* when rage-starved (in combat only — it lowers armor, so it is off by default). *(Moonfire cannot be cast in bear form, so Faerie Fire is the bear's ranged opener.)*
* **Form-Aware Auto-Attack:** The white swing is started automatically in **Cat and Bear** (and never while casting in caster/Moonkin) — see the action-bar note in [Using it](#using-it).
</details>

> **A press is only spent on a cast that can happen.** The shared `Pick` reports success on *"known and learned"*, not on *"accepted"* — so a step that could not be paid for used to consume the press anyway. That matters most where a free attack sits below a paid one: a hunter near empty spent every press on *Hunter's Mark* and Aspect upkeep and never reached Auto Shot, which is the one thing that still works at zero mana. Hunter, Priest and Mage now test affordability in their own send path rather than at each call site. An **unreadable cost answers yes**, so a tooltip that failed to populate can never lock a step out, and heals are untouched (they cast through a different path and already pick their rank against available mana).

> **What the client already knows.** Abilities are no longer cast without the weapon they require (*Shield Slam*, *Shield Block* and *Shield Bash* need a shield; *Backstab* and *Ambush* need a dagger), and *Backstab* is no longer chosen from the front — vanilla has no facing API, but UnitXP_SP3 does. Both checks are **three-state**: an item the client has not cached yet, or a locale whose subtype strings are unknown, answers *"cannot tell"* and changes nothing. Refusing an ability because we failed to identify a weapon would be the worse bug.

> **What the client says when it refuses.** A refused cast is the addon's only evidence for several things it cannot ask about directly, so the messages are matched against the client's own strings — both the `SPELL_FAILED_` and the `ERR_` families, since a melee ability answers with the second, and normalised so a trailing period cannot decide it. A refusal about **us** (facing, movement, resources) clears the spell's throttle and nothing more; only a refusal about the **unit** (line of sight, range) can drop somebody from the heal list, and only while the cast on them is the last thing sent. Cooldown refusals are recognised and deliberately acted on by neither: Nampower can answer "not ready yet" for a press it then fires anyway.

> **Heal only the list (Priest, Druid, Shaman, Paladin).** A switch in the heal priority section, off by default: only the players on the priority list and yourself are healed — for a raid healer assigned to the main tank. Group heals (*Prayer of Healing*, *Holy Nova*, *Wild Growth*, *Chain Heal*) stand down while it is on. With the list empty it heals as usual; dispelling is not affected. The list itself shows up as soon as this switch or *Use priority list* is on, on the tab you heal from (Paladin, Druid and Shaman keep it per tab).

> **Pets are healed too (Priest, Druid, Shaman, Paladin).** A **Pet priority** slider in the heal priority section: 0 never heals a pet, 1 (default) only when no player needs healing or when the pet is your target, 2 ranks pets like players. At 2 a pet on the priority list is healed first like a tank — target it and press *Add target*.

> **Line of sight without guessing.** 1.12 has no API for it — range checks measure distance and know nothing about the pillar in between — so it used to be learned from a refusal, which costs a press and then holds for five seconds regardless of whether you have stepped clear. UnitXP_SP3 answers it outright, and the four healing classes now ask before choosing a target. Without it, the learned blacklist remains the only effect. A group member the client has not even loaded (far away, nearly another zone) counts as out of range, although the client still reports their health.

> **Whose debuff is that?** Most damage-over-time effects do not stack between casters — two warlocks on one mob each get their own *Corruption*. Reading *"a Corruption is on the target"* as *"mine is"* means the second one to arrive applies nothing all fight. Every class here that keeps an owned debuff up now checks ownership: ClassicAPI's caster record where it answers, and otherwise a ledger of what we applied, per target, against the duration the caster supplied. Shared debuffs (*Hunter's Mark*, *Expose Armor*, *Faerie Fire*, *Demoralizing Shout*, *Sunder Armor*) are deliberately exempt — anybody's copy is as good as ours.

<details>
<summary><b>🔮 Warlock</b> — DoT priority, Dark Harvest, Nightfall procs</summary>

A full DoT, survival, execute, and pet kit — working from level 1:
* **A channel filler channels:** With Drain Life or Drain Soul set as the filler there is no gap to fill — those have no cooldown, unlike *Dark Harvest* — so the next channel starts as soon as the last ends. A DoT that would lapse during one is **topped up first** rather than waited out on the wand, which is the rule Dark Harvest has followed since v1.2.6. As Dark Harvest's *between channels* filler the same holds: it may run a little past Dark Harvest's return rather than standing on the wand for the last seconds of the gap, since a channel tick is worth more than a wand shot. A long channel like *Drain Soul* still stands down — fifteen seconds on top of the cooldown is a different trade. With a channel filler the wand runs **only when the channel is unaffordable** — movement is not an exception, so the rotation keeps its DoTs up and waits rather than wanding. An auto-repeat left running from earlier is stopped on the next press. With *Dark Harvest* as the filler the spell protected is the **gap filler**, since the gap between its channels exists by design and the wand is one of the choices offered for it. Below the configured mana floor the wand always runs: that valve exists to stop the rotation casting itself dry.
* **You set how much DoT time a channel needs:** two sliders under *Filler and pet*. **Top up DoTs before Dark Harvest** (default 10s) and **before other channels** (default 5s) decide how much time a DoT must have left before the channel is allowed to start; anything shorter is re-applied first. Split in two because Dark Harvest accelerates the DoTs already on the target — one dropping out mid-channel loses that boost for the rest of it — while the other channels do nothing for them and only need the DoTs to keep running alongside. **0 starts the channel whatever the DoTs are doing.** At the far left, **auto** asks for what the DoTs burn during Dark Harvest: its channel time divided by 0.7 (6.3 s channel = 9 s). The defaults are the values that used to be hardcoded. Channel lengths come from the game at each channel start, haste included, so the rotation knows when Dark Harvest is back; a length is only kept for a channel the rotation sent itself, at least 70% of the listed length and no longer than the spell's base length (Dark Harvest 8 s).
* **Channels end when they end:** The rotation holds still while a channel runs so nothing clips it, and used to wait for the client's stop event — which arrives late on this client and frequently not at all. It now releases on whichever comes first of three things: the event, an **interruption** (including moving, which breaks a channel outright), or the channel's own length with Rapid Deterioration folded in where that talent is confirmed to apply. Measured: 21 channels in one session were released by time because no stop event ever came.
* **Drain Life waits for your DoTs:** Five seconds of channel is five seconds in which no global cooldown is spent, so a DoT expiring inside it loses its ticks and costs a global cooldown to re-apply. Drain Life now yields when a DoT is missing or too short to last the channel — the press applies it instead and the channel starts on the next one. Below half your Drain Life health threshold nothing waits: there it is not a filler.
* **Curse icons are learned, not guessed:** Only *Curse of Agony* ships with a confirmed icon, because a wrong one makes the detection look available, never match, and re-cast the curse every three seconds. The rest are learned from what appears on the target after your own cast, accepted only when the answer is unambiguous, and dropped again if a learned icon stops matching. This is what lets a **dispelled** curse be noticed at all — a timestamp says it has four minutes left.

* **Rain of Fire on an AoE press:** `/sbr run aoe` (or the profile's AoE toggle) channels *Rain of Fire* below the survival steps and above everything single-target — **under the mouse**, and only while the mouse rests on an enemy; hold it on the feet of the pack. Not while moving, like every channel. On by default, its own switch under *Area (AoE press)*.
* **Movement aware:** The client has no speed API, so position is sampled and differenced (via SuperWoW), five times a second on its own timer — and answers *"standing still"* whenever it cannot tell, so it never blocks a cast on a guess. The detection can be switched off (`/sbr move off`, or the minimap panel) for a client that does not report movement cleanly; then everything is attempted and the client decides. **Channels are not attempted while moving** (*Drain Life*, *Drain Soul*, *Dark Harvest*, *Health Funnel*): movement breaks a channel outright, so starting one is a global cooldown spent on nothing. **DoTs with a cast time are skipped while moving** and the chain carries on to the instant ones — cast times count the talents, so *Corruption* is instant at 5/5 *Improved Corruption* and is used while running, while *Immolate* is not. Standing still, the full rotation runs unchanged.
* **DoT Priority Engine:** Keeps your enabled damage-over-time effects up in strict priority — by default *Immolate*, then your chosen Curse, then *Corruption*, then *Siphon Life*, then the Malediction *Curse of Agony*; every DoT row has a **place in the order** slider (1 goes on first, equal numbers keep the default order), so you can set your own — detected by exact spell name (SuperWoW spell ids, with texture fallback). With **Malediction** talented, the secondary *Curse of Agony* that rides alongside a non-Agony main curse is tracked and refreshed on its own too (skipped when the main curse already is Agony or Doom). Recasts are confirmed via SuperWoW's `UNIT_CASTEVENT` rather than assumed successful the instant they're sent — a cast that silently fails retries on the very next press instead of stalling for the rest of the throttle window.
* **Works from Level 1:** A fresh warlock's only damage is *Shadow Bolt*, so the filler **adapts** — the wand filler falls back to Shadow Bolt when no wand is equipped (and a not-yet-learned spell filler does too), then uses the wand automatically the moment you equip one. The DoTs and curse switch themselves on as they are trained.
* **Dark Harvest, DoT-Aware:** *Dark Harvest* channels the instant it comes off cooldown and wand-fills the gap between channels (falling back to *Shadow Bolt* with no wand equipped) instead of leaving the rotation idle. Before committing to a channel it tops up any enabled DoT that would fall off partway through — the channel's own length and the required buffer are scaled by *Rapid Deterioration* and Dark Harvest's faster ticks (30% less time between them), so the check reflects your actual talents rather than a flat number.
* **Survival & Execute (each optional, by priority):** *Drain Life* self-heals when your health dips (drain-tank safety net); *Health Funnel* tops the pet when it drops, as long as your own health is safe; *Shadowburn* instant-executes under a threshold (skipped with zero Soul Shards in the bag, so it can never stall the rotation on a doomed cast); *Drain Soul* channels in the target's last seconds to bank a Soul Shard, optionally stopping early once you're holding enough shards — at that cap a Drain Soul as filler or between Dark Harvests keeps running for its damage and is stopped just before the target dies, so no shard is made. **No Immolate with aggro** (off by default) leaves the two-second cast out while a mob is on you.
* **Talent-Aware Nightfall & Rapid Deterioration:** Aegis reads your **talent tree** to detect *Nightfall* and **auto-fires the free instant *Shadow Bolt*** the moment *Shadow Trance* procs — checked ahead of every other priority (including Drain Life) so a longer action started first can never burn through the whole proc window unused. The proc is spent **once per proc**, and a **fresh proc off the bolt that spent the last one** is picked up rather than sat on: a lingering icon counts down, a new proc restarts the timer, and only the second releases the latch. That latch is maintained ahead of every guard, so a proc landing during a channel is still there when the channel ends. On a Nightfall build Shadow Bolt is **never hard cast** unless you set it as the filler yourself — three seconds of casting is the most expensive press an affliction rotation can make. *Rapid Deterioration* (2 ranks, 3% shorter *Corruption* / *Curse of Agony* / *Siphon Life* / *Dark Harvest* duration per rank) is likewise read from your talent rank and scales every duration estimate the rotation makes.
* **The debuff limit:** A target carries at most 16 debuffs. In a larger group a DoT of yours that was on the target and should still be running, but was pushed off by other players' debuffs, is not recast while the target is full - recasting only pushed it off again. It is tried again when its own duration would have ended, or at once when a slot frees up.
* **Several warlocks on one target:** whether a visible DoT is yours is remembered from your own cast, and with ClassicAPI it ends when the server's timer for your copy ends, not after the spell's listed duration. That record is dropped when the cast is resisted, missed, immune or refused, and when your DoT is no longer on the target, so another warlock's copy is never taken for yours and yours is put back on. Curses without damage (*Weakness*, *Recklessness*, *the Elements*, *Shadow*, *Tongues*) are the exception: they do the same whoever cast them and do not stack, so another warlock's copy counts as up. *Curse of Agony* and *Curse of Doom* count only your own. Breaking Drain Soul for a DoT follows the same rule: it breaks when your copy runs out, even with another warlock's still on.
* **DoTs that do not show in a raid:** after a DoT is sent the rotation waits at most a second for it to show, then goes on with the next DoT or the filler. A DoT sent twice on one target and never seen there pauses for 15 seconds (sooner when it shows, or when a full target frees a slot). With SuperWoW, curses are found by name; icons are no longer learned, since in a raid another player's debuff could be learned instead. The trace shows `debuffs=N`.
* **Refused casts and range:** a DoT the client refuses (out of range, line of sight, facing, moving) or never takes counts as never sent, and a DoT is not sent at all while the target is out of its range. A refused Shadow Bolt off Shadow Trance leaves the proc free, and that bolt is not sent while the target is out of range. *Shadow Bolt on Shadow Trance* off means off, talent or not.
* **Channel options:** *If Drain Life can't reach* picks Drain Soul or Shadow Bolt instead of the wand when Drain Life (filler or between channels) is out of range. *Break Drain Soul for* Corruption, Curse of Agony, Siphon Life, Immolate (one switch each) and *for Shadow Trance* stop a running Drain Soul for those (never on a target under the Drain Soul line). *Before Dark Harvest* either tops up short DoTs first or waits until every DoT has the set time left; while it waits for a DoT whose break switch is on, Drain Soul between channels runs until that DoT runs out. *Wait after moving* (0-1 s) sets how long after stopping no channel starts.
* **Curse Selection:** One curse per target, switchable from the panel or mid-fight with `/sbr curse <alias>` (`coa`, `coe`, `cos`, `cow`, `cor`, `cot`, `cod`, `none`).
* **Life Tap & Low-Mana Safety:** Triggers *Life Tap* only when mana dips below your threshold **and** the health the tap *leaves* stays above your floor — **Keep HP above with aggro** (default 70%) is the floor while a mob is on you. With nothing attacking you, a *Drain Life* is preceded by a tap while the mana bar has room, so the channel heals back health that would otherwise go to waste. **Drain Mana from casters** (off by default) drains a target that has mana instead of tapping below that same line — mobs without mana are never drained. **Tap out of combat** (off) Life Taps with no target up to a mana percent of your choosing before the next pull, and holds auto-targeting while it does. A separate **Stop Immolate below** line (0 = off) keeps the two-second cast off a dying mob independently of the general DoT stop. A **spell lock** (interrupted mid-cast, the school on a cooldown of several seconds) drops the rotation to the wand until it ends. A separate, lower mana floor is a last-resort safety valve — below it, a DoT that needs recasting but can't be afforded no longer gets queued and left to fail; the rotation prefers Life Tap if safe, otherwise drops to the wand.
* **One spell in flight:** Nampower's queue holds exactly one spell, so a second send does not join a line — it replaces what is there. The rotation presses four times a second and used to send on every one of them, which threw away the spell it had just asked for. It now sends once and waits for the client to answer — a cast starting, a channel starting, or a refusal — before deciding again. Once the client has taken the spell, re-deciding resumes and the next spell queues behind it, which is what the queue is for.
* **Cast Queueing & Pet Support:** Cast-time spells use SuperWoW's `QueueSpellByName` so the rotation never clips a cast. The wand also stops itself **ahead of** a tracked DoT expiring (within 1.5s) rather than reactively trying to interrupt a shot that may already be mid-flight. A channel watcher **protects your channels** — *Drain Life*, *Drain Soul*, and *Dark Harvest* can't be clipped by a DoT refresh or the wand on the next press. Optionally sends your pet onto the target, with a **Pet only in melee range** toggle.
</details>

<details>
<summary><b>🌟 Priest</b> — Shadow/leveling damage and Disc/Holy healing in one toggle</summary>

Shadow/leveling damage and Discipline/Holy healing in one module, switched by a single toggle — working from level 1:

* **Two Modes, One Toggle:** with *Heal mode* **off** the priest runs the **shadow/leveling damage** rotation; with it **on** (`/sbr heal on`, or the panel) it becomes a **group healer that weaves damage between heals**. Heal mode runs even with no attackable target, so it works at range. **Dispelling** is a section of its own: *Abolish/Cure Disease* and *Dispel Magic*, with a **Cure first above** slider that sets the crossover between curing and healing. Off by default. A **heal priority list** orders who gets the cast on a near tie, and the same list decides who is dispelled first.
* **Leveling & the 5-Second Rule:** *Mind Blast* on cooldown (the pull and the *Shadow Weaving* trigger), *Shadow Word: Pain* and (Undead) *Devouring Plague* kept rolling, *Holy Fire* when out of Shadowform — then the **wand carries the filler while mana regenerates**. Aegis is a rotation engine, not a HUD, so it *acts* on the five-second rule rather than drawing a timer: when mana drops below a configurable floor the filler falls back to the wand (`/sbr filler wand|flay|smite`) so the priest never casts itself dry. A **Use wand** checkbox toggles wand-weaving off entirely, and if **no wand is equipped** it automatically fills with *Mind Flay* or *Smite* instead — so the wand is never a dead press.
* **Spirit Tap Finisher:** under a configurable target-health %, the rotation bursts with *Pain Spike* (an instant whose damage heals itself back, so only ever a killing blow), then *Mind Blast*, then *Smite* to **secure the killing blow** — and the experience that feeds *Spirit Tap*.
* **Mitigation, Not Over-Bubbling:** *Power Word: Shield* is cast when a mob reaches melee or you drop below half health — and it is **gated on *Weakened Soul*** in every mode, so it never wastes a cast trying to re-shield through the debuff.
* **Shadow (endgame):** hold *Shadowform* (which auto-skips every Holy cast), keep *Shadow Word: Pain* and *Vampiric Embrace* up, *Mind Blast* on cooldown for *Shadow Weaving*, and fill with channelled *Mind Flay*. **Turn *Shadow Word: Pain* and *Vampiric Embrace* off for raids** to respect debuff-slot limits.
* **Responsive Healing (Disc/Holy):** healing is triage, not a fixed rotation. Aegis picks the most-hurt *reachable* party/raid member and **downranks** *Heal* / *Greater Heal* / *Flash Heal* to the size of the deficit (the `+healing` bonus is read from gear, override `/sbr healpower <n>`; *Spiritual Healing* is factored in). *Flash Heal* is **reserved for emergencies** (`/sbr flashat <%>`), *Greater Heal* covers big deficits and *Heal* the efficient sustained healing. Below the Flash Heal line *Flash Heal* goes out, with *Power Word: Shield* first under its own **Shield below** line (default 40%, in combat only, gated on *Weakened Soul*); above it a missing *Renew* comes before the direct heal. *Prayer of Healing* fires when at least 3 members of **your own party** (the one it heals, also in a raid) are under its own **Prayer of Healing below** line (default 70%), **fronted by *Inner Focus*** (when ready) to negate its mana cost. Heals already on their way are counted **per member**, and while a heal is casting no new decision is made (except in its last moment, for Nampower's queue), so spamming the key mid-cast never stacks a second heal on the same target.
* **Book of Prayer and Inspiration (talents):** with *Book of Prayer* talented, the direct heal above the Flash Heal line is swapped when it would repeat the previous healing spell — *Greater Heal* and *Heal* stand in for each other, *Flash Heal* for both, each downranked and only where its smallest rank does not overheal — so the 30% mana refund comes up. Below the Flash Heal line speed still comes first. **Keep Inspiration on the tank** (off by default, with a mana line): in combat, when no one needs healing, a rank 1 *Flash Heal* or *Heal* goes on the tank (the first name on the priority list, else your friendly target) while *Inspiration* is missing on it; a crit puts the armor buff up. A proc takes about 7 to 10 casts.
* **Lesser Heal for the lightly hurt:** **Lesser Heal above** (off by default, line at 80%) heals members between the heal line and that health with downranked *Lesser Heal* instead of *Heal* / *Greater Heal* — cheap, and efficient with `+healing`. Below it *Heal* and *Greater Heal* take over, below the Flash Heal line the shield and *Flash Heal*. Example: heal line 100, Lesser Heal above 80, Flash Heal below 50. The Flash Heal line reads the real health, so a heal still on its way does not delay the emergency heal.
* **Offensive Weave, Wand & Lightwell:** between heals it can weave *Smite* / *Holy Fire* as offensive support while the mana is above a line of your choosing (a nuke still casting is **stopped the moment somebody drops under the heal line**), cast **Holy Nova** (optional, talent) while a set number of enemies stand within 10 yards, fall back to the **wand between heals** below it so the five-second rule refills the pool for the next heal, and place *Lightwell* when out of combat. For a duo, the Assist targeting mode on your partner gives the weave and the wand their target.

> **Verification note:** Heal values are tuned approximations — the rank tables sit at the top of `Class_Priest.lua`; adjust them if downranking over- or under-heals. The *Shadow Weaving* / proc behaviour and the exact *Enlighten* mechanic are best-effort, so confirm names in-game with `/sbr talents` and `/sbr debug`. *(Multi-target Shadow spreads its DoTs as you tab between mobs; the engine is single-target by design and does not tab for you.)*
</details>

<details>
<summary><b>🪄 Mage</b> — Frost / Fire / Arcane, with Turtle's custom spells</summary>

Frost, Fire, and Arcane in one mode-adaptive module, working from level 1 to raiding — switch specs live with `/sbr mode frost|fire|arcane`:

* **Decursing (off by default):** *Remove Lesser Curse* on a cursed party or raid member, cast without changing your target and placed above the damage rotation — a curse left on the group usually costs more than one missed cast. There is no health threshold to weigh it against: a curse is on somebody or it is not. An optional **decurse priority list** orders who is cleaned first, and your friendly target can be put ahead of it.
* **Three Specs, One Button:** **Frost** (the kiting / *Icicles* spec and best leveler), **Fire** (Scorch debuff + Fireball burst), or **Arcane** (Rupture upkeep + Arcane Missiles). The panel *Spec* dropdown or `/sbr mode` switches between them; every ability is *KnowsSpell*-gated, so a level 1 mage plays correctly and each spell switches itself on as it is trained.
* **Frost — Kite & Icicles:** *Frostbolt* nuke, *Frost Nova* to root a mob that reaches melee, *Cone of Cold* as a close-range slow, and *Ice Barrier* kept up (a shield that also boosts Frost damage). *Icicles* is cast whenever its cooldown is up — the Turtle freeze-reset is handled implicitly: *Frostbite* / *Flash Freeze* keep resetting that cooldown, so the engine fires Icicles in the empowered window automatically.
* **Fire — Debuff & Burst:** *Combustion* on cooldown, *Pyroblast* as a **pull-only opener** (gated to a near-full-health target so it is never a 6-second cast stuck mid-fight), *Scorch* to build and maintain the *Fire Vulnerability* debuff to a configurable stack count, *Fire Blast* on cooldown, then *Fireball*. A per-target Scorch throttle means *Fireball* still fills if the debuff can't be read.
* **Arcane — Haste & Upkeep:** keep *Arcane Rupture* on the target, pop *Arcane Power* on cooldown, use *Arcane Surge* **while not hasted** (it is skipped under Arcane Power / MQG, whose haste does not scale its 1.5s GCD), and fill with *Arcane Missiles*.
* **Leveling "Nuke then Wand":** the golden rule of Vanilla mage leveling — nuke a mob to ~30–50% then **wand it to death** to conserve mana. Below a target-health threshold (default 40%, `/sbr wandhp <0-100>`) or a mana floor the rotation finishes with the wand. The `frost` / `fire` / `arcane` presets set wand-finish to 0% for pure caster / raid play.
* **AoE Mode (`/sbr aoe`, or per press `/sbr run aoe`):** kite-AoE — *Frost Nova* to freeze, then with the **Blizzard / Flamestrike at the mouse** switch on the ground spell of the spec (*Flamestrike* for fire), *Cone of Cold* to snare, *Icicles*, then *Arcane Explosion* to finish. The ground spell lands **under the mouse** and is only sent while the mouse rests on an enemy — hold it on the feet of the pack. *Evocation* restores mana when low, and channels (*Arcane Missiles*, *Icicles*, *Blizzard*, *Evocation*) are never clipped.

> **Verification note:** Turtle's custom spells were confirmed by exact name against the client spell DB (*Icicles*, *Arcane Rupture*, *Arcane Surge*, *Flash Freeze*, *Fire Vulnerability*), but their **proc / stack behaviour is best-effort** — confirm with `/sbr debug` if something isn't firing. **Ground-targeted AoE (*Blizzard*, *Flamestrike*) lands under the mouse**, never at the target — see [A few honest notes](#a-few-honest-notes).
</details>

---

## Commands

The primary command is `/sbr` (long form `/aegis`); `/ar` still works everywhere as a legacy
alias from the AutoRota era, so old macros keep functioning.

### Everyone

| Command | What it does |
|---|---|
| `/sbr` | Fire the rotation (your one button) |
| `/sbr ui` | Open the configuration window |
| `/sbr list` | List your saved profiles |
| `/sbr use <name>` | Switch to a profile |
| `/sbr new <name> [template]` | Create a profile from a class template |
| `/sbr del <name>` | Delete a profile |
| `/sbr export [name]` | A profile as a text string to share (the active one when no name is given) |
| `/sbr import` | Paste a shared profile string; it becomes a new profile |
| `/sbr off` | Stop running any profile |
| `/sbr check` | Report whether the active profile suits your learned spells |
| `/sbr reset` | Reseed profiles from the class templates |
| `/sbr acquire on\|off\|assist <name>` | Targeting mode — auto / manual / mirror an ally's target by GUID |
| `/sbrmap` or `/sbr minimap` | Show/hide the minimap button |
| `/sbr debug` | Dump target debuffs and your buffs (names, stacks, textures) |
| `/sbr talents` | Dump every talent and its rank, to confirm exact talent names |
| `/sbr trace` | Toggle the per-press rotation log |
| `/sbr run single\|aoe` | Fire the rotation reading the single or the AoE column for this press (two macros); a bare `/sbr` follows the profile's AoE toggle |
| `/sbr move on\|off` | Movement detection on or off (off: everything is attempted, the client decides) |
| `/sbr deps` | Which client components are present, with the SuperWoW version |
| `/sbr immune [forget <name>\|clear]` | The learned immunity table: list it, drop one mob (or the current target), or empty it |

### Per class

| Command | Class | What it does |
|---|---|---|
| `/sbr spec <…>` | Hunter | Spec tab — `bm/mm/survival` (`/sbr mode` is an alias) |
| `/sbr mode <…>` | Shaman · Mage | Playstyle/spec — `enhancement/elemental/tank/resto` · `frost/fire/arcane` |
| `/sbr aoe` | Warrior · Paladin · Druid · Hunter · Mage | Toggle AoE mode (per press instead: `/sbr run aoe`) |
| `/sbr spell <alias> [on/off]` | Warrior · Hunter | Flip one ability on the active profile. **With no `on`/`off` it toggles**, like `/sbr aoe` — so a single keybind turns an ability on and off, and prints the new state each press. Pass `on` or `off` to force a state instead (useful in a macro that must be idempotent). Paladin form: `/sbr spell <profile> <alias> [on/off]` |
| `/sbr cd <on/elite/off>` | Warrior · Hunter | Cooldown usage mode |
| `/sbr heal <on/off>` | Paladin · Priest | Toggle heal mode |
| `/sbr healat <1-100>` | Paladin · Priest | Heal group members below this % health |
| `/sbr healpower <n>` | Paladin · Priest | Manual +healing override for downranking (0 = auto from gear) |
| `/sbr weave <on/off>` | Druid · Shaman (resto) | Weave damage between heals during downtime |
| `/sbr seal <profile> <debuff/damage> <alias>` | Paladin | Set a seal slot |
| `/sbr strike <off/hs/cs/auto/tank/alternate>` | Paladin | Set which strikes are used |
| `/sbr hsat <1-100>` | Paladin | Health % for the *Holy Shock* emergency heal |
| `/sbr flashat <1-100>` | Priest | Health % for the *Flash Heal* emergency |
| `/sbr filler <wand/flay/smite>` | Priest | DPS filler choice |
| `/sbr cp <1-5>` | Rogue | Minimum combo points before finishing |
| `/sbr curse <alias>` | Warlock | Switch the curse (`coa`, `coe`, `cos`, `cow`, `cor`, `cot`, `cod`, `none`) |
| `/sbr sting <alias>` | Hunter | Maintained sting (`serpent`/`scorpid`/`viper`/`smart`/`none`) — `smart` = Viper on mana users, Serpent otherwise |
| `/sbr style <bleed/shred>` | Druid | Cat style |
| `/sbr form <cat/bear/caster/resto>` | Druid | Preferred form/spec |
| `/sbr dance` | Warrior | Toggle experimental stance dancing |
| `/sbr wandhp <0-100>` | Mage | Target-health % to finish with the wand |

<details>
<summary><b>Ability aliases</b> for <code>/sbr spell</code>, seals, stings and curses</summary>

**Warrior** — `ms`/`mortalstrike`, `bt`/`bloodthirst`, `ss`/`shieldslam`, `ww`/`whirlwind`,
`slam`, `op`/`overpower`, `rev`/`revenge`, `exec`/`execute`, `sa`/`sunder`,
`tc`/`thunderclap`, `hs`/`heroicstrike`, `cleave`, `sweep`/`sweeping`, `dw`/`deathwish`,
`reck`/`recklessness`, `br`/`berserkerrage`, `bld`/`bloodrage`, `sb`/`shieldblock`,
`charge`, `rend`, `bshout`/`battleshout`, `demo`/`demoshout`, `mstrike`/`masterstrike`

**Hunter** — `mark`/`hm`, `steady`/`st`, `arcane`/`as`, `multi`/`ms`, `aimed`/`aim`,
`volley`, `trap`/`immolation`, `raptor`/`rs`, `mongoose`/`mb`, `lac`/`lacerate`, `carve`,
`wc`/`wingclip`, `opener`/`aimedopener`, `aspect`, `kc`/`killcommand`, `baited`, `mend`

> **Toggling Hunter's Mark:** `/sbr spell mark` (or `/sbr spell hm`). Bind that to a key and
> each press flips it, reporting `Hunters Mark on.` / `Hunters Mark off.` in chat — the same
> feel as `/sbr aoe`. `/sbr spell mark on` and `/sbr spell mark off` still set it absolutely.

**Paladin seals** — `sotc`/`crusader`, `sor`/`righteousness`, `soc`/`command`,
`sow`/`wisdom`, `sol`/`light`, `none`

**Hunter stings** — `ss`/`serpent`, `sco`/`scorpid`, `vs`/`viper`, `smart`/`vs>ss` (Viper on
mana users, else Serpent), `none`

**Warlock curses** — `coa`, `coe`, `cos`, `cow`, `cor`, `cot`, `cod`, `none`
</details>

---

## A few honest notes

- **The priorities are hand-tuned, and audited in the open.** `docs/rotations.md` holds the
  researched Turtle 1.18.1 priority for every spec, and
  `docs/audit-phase1-rotations.md` is a per-class report of **where the code and that
  research disagree** — each with a recommendation and the risk of changing it. Nothing is
  quietly "fixed" on paper; changes get tested.
- **Some Turtle spell and proc names are best-effort.** Turtle adds and renames things, and
  a talent's *buff* often has a different name than the talent. Everything is gated, so a
  wrong name simply no-ops rather than erroring — if something never fires, `/sbr debug` and
  `/sbr talents` show you the real strings.
- **AoE is a manual toggle, deliberately.** The 1.12 client can't reliably count nearby
  enemies, so `/sbr aoe` is a keybind rather than a guess.
- **Ground-targeted spells land under the mouse** (Volley, Blizzard, Flamestrike, Rain of Fire,
  Hurricane). Nothing on this client can place them at the target; the rotation uses
  Nampower's quickcast for the one cast and only sends the spell while the mouse rests on an
  enemy — hold it on the feet of the pack when pressing. Without Nampower they stay manual.
- **Mind the debuff cap.** Turtle enforces 32 buffs / 16 debuffs per unit. On raid bosses,
  turn off low-value debuff upkeep (that's why *Shadow Word: Pain* and *Demoralizing Shout*
  have toggles).
- **Imbues and poisons stay off the rotation macro.** Re-imbuing costs a global cooldown, so
  Shaman imbue upkeep auto-applies out of combat and only *reminds* you in combat. Poisons
  need a real click to apply, so they live on the Quick Bar's buttons rather than being cast
  by the rotation.
- **PvP and auto-defensives aren't here yet.** No Ice Block, Shield Wall, or Divine Shield
  automation — that's a planned phase, not a shipped feature.

---

## Under the hood

```
Aegis_SBR/
├── Aegis_SBR.lua           core engine: rotation entry, profiles, targeting,
│                           shared helpers (spell index, buff/debuff snapshots,
│                           swing timer, weapon enchants, spell costs read from
│                           the spellbook tooltip, time-to-kill estimate)
├── Aegis_SBR_UI.lua        config window shell, flat-dark theme, layout
│                           primitives (rows, dropdowns, sliders, spec tabs)
├── Aegis_SBR_BuffUp.lua    optional upkeep monitors: buff watch + rebuff
│                           buttons, and the rogue poison Quick Bar
├── Aegis_SBR_Minimap.lua   minimap button + addon options panel
├── classes/                one rotation module + one config panel per class
│   ├── Class_Warrior.lua      the priority list and its gates
│   ├── Class_Warrior_UI.lua   that class's panel
│   └── …                      ×9 classes
├── Icons/                  flat-dark UI textures (TGA)
├── Fonts/                  PT Sans Narrow (OFL)
├── docs/                   rotation reference, Turtle mechanics, dependency
│                           stack, roadmap, and the per-class rotation audit
└── scripts/verify.py       Lua 5.0 static verifier
```

**One cast per press** is enforced by structure: each priority step returns immediately after
it fires, so a press can never issue two casts and clip itself.

**Everything is Lua 5.0 and 1.12 API only** — no `string.match`, no `#`, no `%` operator, no
secure hooks, and every file must load top-to-bottom in one pass. `scripts/verify.py` checks
bracket balance and define-before-use ordering across the addon; it runs after every change,
because these break at *runtime*, not at load. [`CLAUDE.md`](CLAUDE.md) has the full ruleset
and the reasoning behind each rule.

---

## Something broken?

1. Check the **version** — it's on the config window header and in the `.toc`. Quote it.
2. Run **`/sbr debug`** (live buff/debuff names) and **`/sbr trace`** (per-press decisions).
   Between them, most "why won't it cast X" questions answer themselves.
3. Tell us on **[Discord](https://discord.gg/Hr66t25vE7)** or open an
   [issue](https://github.com/Torchlite-bit/Aegis_SBR/issues). Screenshots help enormously,
   especially for anything layout-related.

<details>
<summary><b>"Unknown command: /sbr"</b> from MacroErrorChecker and friends</summary>

That's a false positive. Macro validation addons check against a static list of Blizzard's
built-in slash commands and can't see third-party slash engines. If `/sbr ui` opens the
window, everything is working — ignore the warning, or whitelist the command (SCRM supports
this).
</details>

<details>
<summary><b>My character uses abilities but doesn't auto-attack</b></summary>

On a melee class, Aegis starts your white swing by toggling the standard **Attack** ability,
which it finds by scanning your action bars. If **Attack** isn't on any bar, there's nothing
to toggle. Drag it from your spellbook (**P** → *General*) onto any slot — and for Druids,
onto a bar that survives shapeshifting. (With **SuperCleveRoidMacros** installed, it manages
attacks instead and Aegis stays out of the way.)
</details>

---

## Contributing

PRs welcome — come say hi on **[Discord](https://discord.gg/Hr66t25vE7)** first if you're
planning something big.

Four requests:

1. Keep inside the 1.12 / Lua 5.0 rules in [`CLAUDE.md`](CLAUDE.md) — they're there because
   breaking them fails at *runtime*, not at load.
2. Run `python3 scripts/verify.py --all` before you push. It must pass.
3. **Don't change a rotation priority without saying why.** The per-class lists are
   hand-tuned; if research disagrees with the code, that belongs in
   `docs/audit-phase1-rotations.md` as a discussion, not a silent edit.
4. Bump the version in **all three** spots (`.toc`, `ver` in `Aegis_SBR.lua`, the README
   version badge) and add a line to [`CHANGELOG.md`](CHANGELOG.md).

## Thanks

**Dio** found the reason the warrior's Slam swing gate had never worked — the swing timer is
kept on the class module, and the warrior was the one class asking the core for it — and
contributed the auto-attack event anchor and the Overpower retry that came with it.

## License

MIT — see [LICENSE](LICENSE).

---

<div align="center">

**[💬 Discord](https://discord.gg/Hr66t25vE7)** · **[📜 Changelog](CHANGELOG.md)** · **[🐛 Issues](https://github.com/Torchlite-bit/Aegis_SBR/issues)**

*Aegis: Single Button Rotation is part of the Aegis addon series. One key. Go fight something.* ⚔️

</div>
