-- ============================================================
-- Class_Warlock_UI  -  warlock window body for Aegis_SBR
-- Builds and binds only the warlock specific controls. The shared
-- window shell and profile management live in Aegis_SBR_UI.lua.
-- Uses the shell's scroll layout (M.useScrollLayout).
-- ============================================================

local M = Aegis_SBR.classes.WARLOCK
M.useScrollLayout = true

-- ============================================================
-- build body (warlock controls)
-- ============================================================
function M:BuildBody(ui, parent)
    local L = ui:NewLayout(parent)
    -- set(field) writes ui.buf[field]; slider frame names differ from their
    -- buf fields, so the layout key (frame name) and the field are passed apart.
    local function set(field) return function(v) if ui.buf then ui.buf[field] = v; ui:Refresh() end end end
    L:MacroNote()

    L:Header("Damage over time")
    -- Each DoT carries its place in the order (1 first) on the slider.
    local function order(key, field) return { key = key, min = 1, max = 5, step = 1, onChange = set(field) } end
    self.immoRow = L:Row{ key = "useImmolate", label = "Immolate", spell = "Immolate", onToggle = set("useImmolate"),
        slider = order("ordImmolate", "orderImmolate") }
    self.corrRow = L:Row{ key = "useCorruption", label = "Corruption", spell = "Corruption", onToggle = set("useCorruption"),
        slider = order("ordCorruption", "orderCorruption") }
    self.siphRow = L:Row{ key = "useSiphonLife", label = "Siphon Life", spell = "Siphon Life", onToggle = set("useSiphonLife"),
        slider = order("ordSiphonLife", "orderSiphonLife") }
    self.curseDD = L:Dropdown("curse", "Curse", 200, set("curse"))
    self.curseOrderRow = L:Row{ label = "Curse: place in the order", slider = order("ordCurse", "orderCurse") }
    self.coaRow = L:Row{ key = "coaSecondary", label = "Keep Curse of Agony up too (Malediction)", spell = "Curse of Agony", onToggle = set("coaSecondary"),
        slider = order("ordCoaSecondary", "orderCoaSecondary") }

    L:Header("Filler and pet")
    self.fillerDD = L:Dropdown("filler", "Filler", 200, set("filler"))
    self.gapDD = L:Dropdown("dhGapFiller", "Between channels", 200, set("dhGapFiller"))
    self.dlAltDD = L:Dropdown("dlOutOfRange", "If Drain Life can't reach", 200, set("dlOutOfRange"))
    self.dhModeDD = L:Dropdown("dhDotMode", "Before Dark Harvest", 200, set("dhDotMode"))
    self.dhDotRow = L:Row{ label = "Top up DoTs before Dark Harvest",
        slider = { key = "dhDot", min = -1, max = 20, step = 1, suffix = "s", onChange = set("dhDotRemain") } }
    self.chanDotRow = L:Row{ label = "Top up DoTs before other channels",
        slider = { key = "chDot", min = 0, max = 20, step = 1, suffix = "s", onChange = set("chanDotRemain") } }
    self.petRow = L:Row{ key = "petAttack", label = "Send pet to attack", onToggle = set("petAttack") }
    self.petMeleeRow = L:Row{ key = "petMeleeOnly", label = "Pet melee only", onToggle = set("petMeleeOnly") }
    self.nightfallRow = L:Row{ key = "useTrance", label = "Shadow Bolt on Shadow Trance", spell = "Shadow Bolt", onToggle = set("useTrance") }
    self.moveWaitRow = L:Row{ label = "Wait after moving",
        slider = { key = "moveWait", min = 0, max = 1, step = 0.1, suffix = "s", onChange = set("moveWait") } }

    L:Header("Area (AoE press)")
    self.hellfireRow = L:Row{ key = "useHellfire", label = "Hellfire when the pack is on you", spell = "Hellfire", onToggle = set("useHellfire"),
        slider = { key = "hfHp", min = 0, max = 100, step = 5, suffix = "%", onChange = set("hellfireHp") } }
    self.rofRow = L:Row{ key = "useRainOfFire", label = "Rain of Fire at the mouse", spell = "Rain of Fire", onToggle = set("useRainOfFire") }

    L:Header("Mana (Life Tap)")
    self.tapRow = L:Row{ key = "lifeTap", label = "Use Life Tap", spell = "Life Tap", onToggle = set("lifeTap"),
        slider = { key = "ltMana", min = 0, max = 100, step = 5, suffix = "%", onChange = set("lifeTapMana") } }
    self.tapHpRow = L:Row{ label = "Keep HP above",
        slider = { key = "ltHp", min = 0, max = 100, step = 5, suffix = "%", onChange = set("lifeTapHpMin") } }
    self.tapAggroRow = L:Row{ label = "Keep HP above with aggro",
        slider = { key = "ltAggro", min = 0, max = 100, step = 5, suffix = "%", onChange = set("lifeTapAggroHp") } }
    self.tapIdleRow = L:Row{ key = "lifeTapIdle", label = "Tap out of combat up to", spell = "Life Tap", onToggle = set("lifeTapIdle"),
        slider = { key = "ltIdle", min = 0, max = 100, step = 5, suffix = "%", onChange = set("lifeTapIdleMana") } }
    self.drainManaRow = L:Row{ key = "drainMana", label = "Drain Mana from casters", spell = "Drain Mana", onToggle = set("drainMana") }
    self.wandFloorRow = L:Row{ label = "Wand below mana",
        slider = { key = "wmFloor", min = 0, max = 50, step = 5, suffix = "%", onChange = set("wandManaFloor") } }

    L:Header("Execute (target low HP)")
    self.sburnRow = L:Row{ key = "useShadowburn", label = "Shadowburn", spell = "Shadowburn", onToggle = set("useShadowburn"),
        slider = { key = "sbHp", min = 0, max = 100, step = 5, suffix = "%", onChange = set("shadowburnHp") } }
    self.dsoulRow = L:Row{ key = "useDrainSoul", label = "Drain Soul", spell = "Drain Soul", onToggle = set("useDrainSoul"),
        slider = { key = "dsHp", min = 0, max = 100, step = 5, suffix = "%", onChange = set("drainSoulHp") } }
    self.dsBreakCorrRow = L:Row{ key = "dsBreakCorruption", label = "Break Drain Soul for Corruption", spell = "Drain Soul", onToggle = set("dsBreakCorruption") }
    self.dsBreakCoaRow = L:Row{ key = "dsBreakCoA", label = "Break Drain Soul for Curse of Agony", spell = "Drain Soul", onToggle = set("dsBreakCoA") }
    self.dsBreakSiphRow = L:Row{ key = "dsBreakSiphonLife", label = "Break Drain Soul for Siphon Life", spell = "Drain Soul", onToggle = set("dsBreakSiphonLife") }
    self.dsBreakImmoRow = L:Row{ key = "dsBreakImmolate", label = "Break Drain Soul for Immolate", spell = "Drain Soul", onToggle = set("dsBreakImmolate") }
    self.dsBreakTranceRow = L:Row{ key = "dsBreakTrance", label = "Break Drain Soul for Shadow Trance", spell = "Drain Soul", onToggle = set("dsBreakTrance") }
    self.shardRow = L:Row{ key = "keepShards", label = "Stop early to keep shards", onToggle = set("keepShards"),
        slider = { key = "shardTarget", min = 1, max = 60, step = 1, suffix = "", onChange = set("shardTarget") } }
    self.dotStopRow = L:Row{ label = "Stop new DoTs below",
        slider = { key = "dotStopHp", min = 0, max = 50, step = 5, suffix = "%", onChange = set("dotStopHp") } }
    self.dotStopCorrRow = L:Row{ key = "dotStopKeepCorruption", label = "Keep Corruption up anyway", spell = "Corruption",
        onToggle = set("dotStopKeepCorruption") }
    self.immoStopRow = L:Row{ label = "Stop Immolate below",
        slider = { key = "immoStopHp", min = 0, max = 60, step = 5, suffix = "%", onChange = set("immolateStopHp") } }
    self.immoAggroRow = L:Row{ key = "immolateNoAggro", label = "No Immolate with aggro", spell = "Immolate", onToggle = set("immolateNoAggro") }

    L:Header("Survival")
    self.drainRow = L:Row{ key = "drainLifeSustain", label = "Drain Life when low", spell = "Drain Life", onToggle = set("drainLifeSustain"),
        slider = { key = "dlHp", min = 0, max = 100, step = 5, suffix = "%", onChange = set("drainLifeHp") } }
    self.funnelRow = L:Row{ key = "healthFunnel", label = "Health Funnel", spell = "Health Funnel", onToggle = set("healthFunnel"),
        slider = { key = "hfPet", min = 0, max = 100, step = 5, suffix = "%", onChange = set("healthFunnelPetHp") } }
    self.funnelSelfRow = L:Row{ label = "Keep your HP above",
        slider = { key = "hfSelf", min = 0, max = 100, step = 5, suffix = "%", onChange = set("healthFunnelHpMin") } }

    L:Finish()

    ui:Tip(self.immoRow.cb, "Immolate", "Direct fire damage plus a fire damage over time.")
    ui:Tip(self.corrRow.cb, "Corruption", "Shadow damage over time.")
    ui:Tip(self.siphRow.cb, "Siphon Life", "Shadow damage over time that also heals you.")
    for _, row in ipairs({ self.immoRow, self.corrRow, self.siphRow, self.curseOrderRow, self.coaRow }) do
        ui:Tip(row.slider, "Place in the DoT order", "1 goes on first. The missing DoT with the lowest number is applied first; equal numbers keep the default order.", "Default: Immolate 1, curse 2, Corruption 3, Siphon Life 4, the Malediction Curse of Agony 5.")
    end
    ui:Tip(self.curseDD, "Curse", "One curse per target. Curse of Agony has exact upkeep,", "others are reapplied on a timer for now.")
    ui:Tip(self.coaRow.cb, "Keep Curse of Agony up too", "Malediction lets Curse of Agony run beside your main curse but it expires sooner.", "When on, only Curse of Agony is recast as it falls off. Not used with Curse of Doom or when it already is the main curse.")
    ui:Tip(self.fillerDD, "Filler", "Used when every enabled DoT is up.", "Wand conserves mana, Shadow Bolt and Drain Life spend it. Drain Soul is for a low-level warlock with no wand: a channel, so it yields whenever a DoT would lapse during it.")
    ui:Tip(self.gapDD, "Between channels", "What to use while Dark Harvest is on cooldown. Only applies when Dark Harvest is your filler.", "Only started when nothing needs you during the channel: no DoT about to lapse, no Dark Harvest coming up mid-channel. Otherwise the wand covers the gap.")
    ui:Tip(self.dlAltDD, "If Drain Life can't reach", "Drain Life (filler or between channels) out of range, or a target that takes no life drain: what goes instead.", "Drain Soul only where it reaches itself. Below the wand mana line, and when nothing else goes, the wand.")
    ui:Tip(self.dhModeDD, "Before Dark Harvest", "Top up short DoTs: a DoT with less time left than the slider below is renewed early, then Dark Harvest starts.", "Wait for fresh DoTs: nothing is renewed early; Dark Harvest waits until every DoT has that much time left, and the filler between channels runs meanwhile.")
    ui:Tip(self.moveWaitRow.slider, "Wait after moving", "How long after you stop no channel is started (Drain Life, Drain Soul, Dark Harvest). Instant spells are not affected.", "Lower: fewer idle presses after moving, but more channels broken by the last step. Default 1.0 s.")
    for _, r in ipairs({ { self.dsBreakCorrRow, "Corruption" }, { self.dsBreakCoaRow, "Curse of Agony" },
        { self.dsBreakSiphRow, "Siphon Life" }, { self.dsBreakImmoRow, "Immolate" } }) do
        ui:Tip(r[1].cb, "Break Drain Soul for " .. r[2], "A running Drain Soul is stopped when your " .. r[2] .. " has run out, and it is put back on.",
            "With Wait for fresh DoTs and Drain Soul between channels, Drain Soul also fills the wait for this DoT instead of nothing. Not on a target under the Drain Soul line (the shard) and not below Stop new DoTs. Off by default.")
    end
    ui:Tip(self.dsBreakTranceRow.cb, "Break Drain Soul for Shadow Trance", "A Shadow Trance proc stops a running Drain Soul for the free Shadow Bolt.", "Not on a target under the Drain Soul line (the shard). Off by default.")
    ui:Tip(self.petRow.cb, "Pet attack", "Send the active pet onto your target.")
    ui:Tip(self.petMeleeRow.cb, "Pet only in melee range", "Send the pet only when the target is within melee range,", "so an accidentally targeted far enemy does not pull the pet away.")
    ui:Tip(self.nightfallRow.cb, "Shadow Bolt on Shadow Trance", "When the Nightfall proc lights up, fire the free instant Shadow Bolt.", "On by default. Off: the proc is left alone, talent or not. Only used when the filler is not already Shadow Bolt.")
    ui:Tip(self.hellfireRow.cb, "Hellfire", "On an AoE press with a mob in melee range: channel Hellfire, ahead of Rain of Fire. It burns you too, so only above the health on the slider.", "Not while moving, like every channel.")
    ui:Tip(self.hellfireRow.slider, "Hellfire above", "Your health percent above which Hellfire is used.")
    ui:Tip(self.rofRow.cb, "Rain of Fire at the mouse", "On an AoE press (/sbr run aoe). Lands under the mouse: hold the mouse on the feet of the pack when pressing; with the mouse off any enemy the press skips it. Not while moving.")
    ui:Tip(self.tapRow.cb, "Life Tap", "Convert health to mana when mana is low and health is high.", "Also before Drain Life when nothing is attacking you and the mana bar has room: the channel gives the health back.")
    ui:Tip(self.tapRow.slider, "Tap below mana", "Life Tap only when mana is under this value.")
    ui:Tip(self.tapHpRow.slider, "Keep HP above", "Life Tap only when your health AFTER the tap stays over this value.")
    ui:Tip(self.tapAggroRow.slider, "Keep HP above with aggro", "The same line while a mob is attacking you. The higher of the two applies.", "With a mob on you there is also no Life Tap ahead of Drain Life.")
    ui:Tip(self.tapIdleRow.cb, "Tap out of combat", "With no target and out of combat, each press Life Taps until mana reaches the slider value - the HP floor above still applies.")
    ui:Tip(self.tapIdleRow.slider, "Tap up to", "Mana percent to reach before the next pull. 100 = full.")
    ui:Tip(self.drainManaRow.cb, "Drain Mana from casters", "Below the Life Tap mana line, a target with mana is drained instead of tapping. Mobs without mana are never drained; Life Tap covers those.", "A channel: not while moving, and lapsing DoTs are topped up first.")
    ui:Tip(self.dhDotRow.slider, "Top up DoTs before Dark Harvest",
        "A DoT with less time left than this is re-applied before Dark Harvest starts.",
        "Dark Harvest speeds up the DoTs already on the target, so one that drops out partway through loses that boost for the rest of the channel - which is why this margin is the larger of the two. 0 starts the channel whatever the DoTs are doing. Far left, auto: what the DoTs burn during Dark Harvest - its channel time as the game reported it at the last cast, divided by 0.7 (6.3 s channel = 9 s).")
    ui:Tip(self.chanDotRow.slider, "Top up DoTs before other channels",
        "The same, for Drain Life, Drain Soul and anything else used as a filler or between Dark Harvest channels.",
        "These channels do nothing for your DoTs - the only question is whether they keep running alongside, so a shorter margin is usually enough. The rotation holds the whole press for a channel, so anything due inside it has to go out first. 0 starts the channel whatever the DoTs are doing.")
    ui:Tip(self.wandFloorRow.slider, "Wand below mana", "Below this mana percent, switch to the wand instead of stalling on a DoT you cannot afford right now (Life Tap is tried first if it is safe to use).")
    ui:Tip(self.sburnRow.cb, "Shadowburn", "Instant execute under the threshold below. Costs a Soul Shard and has a cooldown.", "Burst finish; if you want the shard instead, use Drain Soul.")
    ui:Tip(self.dsoulRow.cb, "Drain Soul", "Channel in the target's last seconds to bank a Soul Shard and regen mana.", "If both this and Shadowburn are on, Shadowburn fires first when ready.")
    ui:Tip(self.sburnRow.slider, "Burn below", "Target health percent under which Shadowburn fires.")
    ui:Tip(self.dsoulRow.slider, "Drain below", "Target health percent under which Drain Soul channels.")
    ui:Tip(self.shardRow.cb, "Stop early to keep shards", "At this many shards no new shard is made: the execute Drain Soul is not started, and a Drain Soul as the filler or between Dark Harvests keeps running for its damage but is stopped just before the target dies.")
    ui:Tip(self.immoAggroRow.cb, "No Immolate with aggro", "While a mob is attacking you, Immolate is left out: its two second cast takes pushback. The instant DoTs keep going.")
    ui:Tip(self.shardRow.slider, "Shard target", "Drain Soul keeps finishing targets while you hold fewer shards than this.")
    ui:Tip(self.dotStopRow.slider, "Stop new DoTs below", "Below this target health, no damage-over-time effect is applied or refreshed any more - the press goes to your filler instead.", "A fresh DoT never earns its mana back on a mob about to die: Siphon Life needs most of its 30s to break even and Curse of Agony's damage comes at the end. Set to 0 to switch this off. DoTs already ticking are never cancelled.")
    ui:Tip(self.immoStopRow.slider, "Stop Immolate below", "Below this target health Immolate is neither applied nor topped up - its two second cast is not repaid on a dying mob. Separate from the line above, so the instant DoTs can keep going longer. 0 = off.")
    ui:Tip(self.dotStopCorrRow.cb, "Keep Corruption up anyway", "Exempt Corruption from the stop above, so it alone is still refreshed while the target is nearly dead.", "Corruption is the shortest and most mana-efficient of the DoTs, which is why it is the one worth refreshing when nothing else is.")
    ui:Tip(self.drainRow.cb, "Drain Life when low", "Self-heal channel when your health dips below the value - the drain-tank safety net.")
    ui:Tip(self.funnelRow.cb, "Health Funnel pet", "Top the pet up when it drops, as long as your own health is safe (it transfers yours to the pet).")
    ui:Tip(self.drainRow.slider, "Heal below", "Your health percent under which Drain Life is channeled.")
    ui:Tip(self.funnelRow.slider, "Pet below", "Pet health percent under which Health Funnel is cast.")
    ui:Tip(self.funnelSelfRow.slider, "Keep your HP above", "Never Health Funnel while your own health is under this value.")
end

-- ============================================================
-- refresh body (warlock binding)
-- ============================================================
function M:RefreshBody(ui, buf)
    -- curse dropdown: none plus the curses the warlock knows
    local co = { { label = "(none)", value = "" } }
    local av = self:AvailableCursesOf()
    for i = 1, table.getn(av) do co[i + 1] = { label = av[i], value = av[i] } end
    local ccur = buf.curse or ""
    local cshown, cc
    if ccur == "" then cshown, cc = "(none)", ui.COL.white
    elseif self:KnowsSpell(ccur) then cshown, cc = ccur, ui.COL.white
    else cshown, cc = ccur .. " (not learned)", ui.COL.red end
    ui:SetDropdown(self.curseDD, co, ccur, cshown, cc)

    -- filler dropdown: wand is always available, the casts only if known
    local fo = { { label = "Wand (Shoot)", value = "Shoot" } }
    if self:KnowsSpell("Shadow Bolt") then table.insert(fo, { label = "Shadow Bolt", value = "Shadow Bolt" }) end
    if self:KnowsSpell("Drain Life")  then table.insert(fo, { label = "Drain Life",  value = "Drain Life" })  end
    if self:KnowsSpell("Drain Soul")  then table.insert(fo, { label = "Drain Soul",  value = "Drain Soul" })  end
    if self:KnowsSpell("Dark Harvest") then table.insert(fo, { label = "Dark Harvest", value = "Dark Harvest" }) end
    local fcur = buf.filler or "Shoot"
    local fshown, fc
    if fcur == "Shoot" then fshown, fc = "Wand (Shoot)", ui.COL.white
    elseif self:KnowsSpell(fcur) then fshown, fc = fcur, ui.COL.white
    else fshown, fc = fcur .. " (not learned)", ui.COL.red end
    ui:SetDropdown(self.fillerDD, fo, fcur, fshown, fc)

    -- Gap filler: only meaningful while Dark Harvest is the chosen filler, so
    -- it is greyed out otherwise rather than silently doing nothing.
    local go = { { label = "Wand (Shoot)", value = "Shoot" } }
    if self:KnowsSpell("Shadow Bolt") then table.insert(go, { label = "Shadow Bolt", value = "Shadow Bolt" }) end
    if self:KnowsSpell("Drain Life")  then table.insert(go, { label = "Drain Life",  value = "Drain Life" })  end
    if self:KnowsSpell("Drain Soul")  then table.insert(go, { label = "Drain Soul",  value = "Drain Soul" })  end
    local gcur = buf.dhGapFiller or "Shoot"
    local gshown, gc
    if gcur == "Shoot" then gshown, gc = "Wand (Shoot)", ui.COL.white
    elseif self:KnowsSpell(gcur) then gshown, gc = gcur, ui.COL.white
    else gshown, gc = gcur .. " (not learned)", ui.COL.red end
    if fcur ~= "Dark Harvest" then gshown, gc = gshown .. " (Dark Harvest only)", ui.COL.grey end
    ui:SetDropdown(self.gapDD, go, gcur, gshown, gc)

    -- Drain Life out of range: the alternative
    local ao = { { label = "Wand (Shoot)", value = "Shoot" } }
    if self:KnowsSpell("Drain Soul")  then table.insert(ao, { label = "Drain Soul",  value = "Drain Soul" })  end
    if self:KnowsSpell("Shadow Bolt") then table.insert(ao, { label = "Shadow Bolt", value = "Shadow Bolt" }) end
    local acur = buf.dlOutOfRange or "Shoot"
    local ashown = (acur == "Shoot") and "Wand (Shoot)" or acur
    local usesDL = fcur == "Drain Life" or (fcur == "Dark Harvest" and gcur == "Drain Life")
    ui:SetDropdown(self.dlAltDD, ao, acur, usesDL and ashown or (ashown .. " (Drain Life only)"), usesDL and ui.COL.white or ui.COL.grey)

    -- Before Dark Harvest: refresh or wait
    local mo = { { label = "Top up short DoTs", value = "refresh" }, { label = "Wait for fresh DoTs", value = "wait" } }
    local mcur = buf.dhDotMode or "refresh"
    local mshown = (mcur == "wait") and "Wait for fresh DoTs" or "Top up short DoTs"
    ui:SetDropdown(self.dhModeDD, mo, mcur, (fcur == "Dark Harvest") and mshown or (mshown .. " (Dark Harvest only)"),
        (fcur == "Dark Harvest") and ui.COL.white or ui.COL.grey)
    self.dhDotRow.label:SetText((mcur == "wait") and "Dark Harvest needs DoTs with at least" or "Top up DoTs before Dark Harvest")

    local mw = buf.moveWait or 1.0
    self.moveWaitRow.slider:SetValue(mw)
    self.moveWaitRow.slider.valText:SetText(string.format("%.1fs", mw))
    -- One switch per DoT; greyed out while that DoT is not in use.
    local coaUsed = buf.curse == "Curse of Agony"
        or (buf.coaSecondary and buf.curse ~= "Curse of Doom")
    for _, r in ipairs({ { self.dsBreakCorrRow, buf.dsBreakCorruption, buf.useCorruption },
        { self.dsBreakCoaRow, buf.dsBreakCoA, coaUsed },
        { self.dsBreakSiphRow, buf.dsBreakSiphonLife, buf.useSiphonLife },
        { self.dsBreakImmoRow, buf.dsBreakImmolate, buf.useImmolate } }) do
        ui:BindCheck(r[1], r[2], "Drain Soul")
        if not r[3] then ui:Color(r[1].label, ui.COL.grey) end
    end
    ui:BindCheck(self.dsBreakTranceRow, buf.dsBreakTrance, "Drain Soul")

    ui:BindCheck(self.immoRow, buf.useImmolate)
    ui:BindCheck(self.corrRow, buf.useCorruption)
    ui:BindCheck(self.siphRow, buf.useSiphonLife)
    ui:BindCheck(self.coaRow, buf.coaSecondary)
    local function bindOrder(row, v, on)
        row.slider:SetValue(v); row.slider.valText:SetText("#" .. v)
        ui:SliderEnable(row.slider, on and true or false)
    end
    bindOrder(self.immoRow, buf.orderImmolate or 1, buf.useImmolate)
    bindOrder(self.curseOrderRow, buf.orderCurse or 2, (buf.curse or "") ~= "")
    bindOrder(self.corrRow, buf.orderCorruption or 3, buf.useCorruption)
    bindOrder(self.siphRow, buf.orderSiphonLife or 4, buf.useSiphonLife)
    bindOrder(self.coaRow, buf.orderCoaSecondary or 5, buf.coaSecondary)
    -- The secondary Curse of Agony is pointless when it already is the main
    -- curse and impossible with Curse of Doom, so grey it out in those cases.
    if buf.curse == "Curse of Agony" or buf.curse == "Curse of Doom" then
        self.coaRow.cb:Disable()
        ui:Color(self.coaRow.label, ui.COL.grey)
    end
    ui:BindCheck(self.petRow, buf.petAttack)
    ui:BindCheck(self.petMeleeRow, buf.petMeleeOnly)
    if not buf.petAttack then
        self.petMeleeRow.cb:Disable()
        ui:Color(self.petMeleeRow.label, ui.COL.grey)
    end
    ui:BindCheck(self.nightfallRow, buf.useTrance ~= false)
    ui:BindCheck(self.rofRow, buf.useRainOfFire, "Rain of Fire")
    ui:BindCheck(self.hellfireRow, buf.useHellfire, "Hellfire")
    self.hellfireRow.slider:SetValue(buf.hellfireHp or 50); self.hellfireRow.slider.valText:SetText((buf.hellfireHp or 50) .. "%")
    ui:SliderEnable(self.hellfireRow.slider, buf.useHellfire and true or false)
    ui:BindCheck(self.tapRow, buf.lifeTap)
    ui:BindCheck(self.tapIdleRow, buf.lifeTapIdle, "Life Tap")
    ui:BindCheck(self.drainManaRow, buf.drainMana, "Drain Mana")
    self.tapIdleRow.slider:SetValue(buf.lifeTapIdleMana or 100); self.tapIdleRow.slider.valText:SetText((buf.lifeTapIdleMana or 100) .. "%")
    ui:SliderEnable(self.tapIdleRow.slider, buf.lifeTapIdle and true or false)

    self.tapRow.slider:SetValue(buf.lifeTapMana or 0);  self.tapRow.slider.valText:SetText((buf.lifeTapMana or 0) .. "%")
    self.tapHpRow.slider:SetValue(buf.lifeTapHpMin or 0); self.tapHpRow.slider.valText:SetText((buf.lifeTapHpMin or 0) .. "%")
    local tapOn = self:KnowsSpell("Life Tap") and buf.lifeTap
    ui:SliderEnable(self.tapRow.slider, tapOn and true or false)
    ui:SliderEnable(self.tapHpRow.slider, tapOn and true or false)
    self.tapAggroRow.slider:SetValue(buf.lifeTapAggroHp or 70); self.tapAggroRow.slider.valText:SetText((buf.lifeTapAggroHp or 70) .. "%")
    ui:SliderEnable(self.tapAggroRow.slider, tapOn and true or false)

    -- Always active: a safety net independent of the Life Tap toggle above.
    local dhd = buf.dhDotRemain or 0
    self.dhDotRow.slider:SetValue(dhd); self.dhDotRow.slider.valText:SetText(dhd < 0 and "auto" or (dhd .. "s"))
    ui:SliderEnable(self.dhDotRow.slider, true)
    self.chanDotRow.slider:SetValue(buf.chanDotRemain or 0); self.chanDotRow.slider.valText:SetText((buf.chanDotRemain or 0) .. "s")
    ui:SliderEnable(self.chanDotRow.slider, true)
    self.wandFloorRow.slider:SetValue(buf.wandManaFloor or 0); self.wandFloorRow.slider.valText:SetText((buf.wandManaFloor or 0) .. "%")
    ui:SliderEnable(self.wandFloorRow.slider, true)

    -- Execute
    ui:BindCheck(self.sburnRow, buf.useShadowburn)
    ui:BindCheck(self.dsoulRow, buf.useDrainSoul)
    ui:BindCheck(self.shardRow, buf.keepShards)
    self.sburnRow.slider:SetValue(buf.shadowburnHp or 0); self.sburnRow.slider.valText:SetText((buf.shadowburnHp or 0) .. "%")
    self.dsoulRow.slider:SetValue(buf.drainSoulHp or 0);  self.dsoulRow.slider.valText:SetText((buf.drainSoulHp or 0) .. "%")
    self.shardRow.slider:SetValue(buf.shardTarget or 1);  self.shardRow.slider.valText:SetText(tostring(buf.shardTarget or 1))
    ui:SliderEnable(self.sburnRow.slider, self:KnowsSpell("Shadowburn") and buf.useShadowburn)

    -- With Drain Soul chosen as the filler it already runs above the execute
    -- threshold as well, so the execute finisher has nothing left to add - the
    -- setting would sit there looking meaningful while changing nothing. Greyed
    -- out and relabelled rather than silently ignored.
    -- KnowsSpell-gated so an unlearned Drain Soul keeps BindCheck's own
    -- "(not learned)" label instead of being relabelled over it.
    local dsIsFiller = (buf.filler == "Drain Soul") and self:KnowsSpell("Drain Soul")
    if dsIsFiller then
        self.dsoulRow.cb:Disable()
        self.dsoulRow.label:SetText(self.dsoulRow.baseText .. " - already the filler")
        ui:Color(self.dsoulRow.label, ui.COL.grey)
    end
    ui:SliderEnable(self.dsoulRow.slider, self:KnowsSpell("Drain Soul") and buf.useDrainSoul and not dsIsFiller)

    -- Keeping shards is a refinement of the Drain Soul finisher, so grey it
    -- out whenever that finisher itself is off, unlearned, or superseded above.
    local dsoulOn = self:KnowsSpell("Drain Soul")
        and ((buf.useDrainSoul and not dsIsFiller) or dsIsFiller
            or (buf.filler == "Dark Harvest" and buf.dhGapFiller == "Drain Soul"))
    if not dsoulOn then
        self.shardRow.cb:Disable()
        ui:Color(self.shardRow.label, ui.COL.grey)
    end
    ui:SliderEnable(self.shardRow.slider, dsoulOn and buf.keepShards)

    -- DoT stop: the slider is always live (0 switches the feature off), and the
    -- Corruption exception only means anything while the stop is actually armed.
    self.dotStopRow.slider:SetValue(buf.dotStopHp or 0)
    self.dotStopRow.slider.valText:SetText((buf.dotStopHp or 0) .. "%")
    ui:SliderEnable(self.dotStopRow.slider, true)
    self.immoStopRow.slider:SetValue(buf.immolateStopHp or 0)
    self.immoStopRow.slider.valText:SetText((buf.immolateStopHp or 0) .. "%")
    ui:SliderEnable(self.immoStopRow.slider, buf.useImmolate and true or false)
    ui:BindCheck(self.immoAggroRow, buf.immolateNoAggro, "Immolate")
    ui:BindCheck(self.dotStopCorrRow, buf.dotStopKeepCorruption)
    if (buf.dotStopHp or 0) <= 0 then
        self.dotStopCorrRow.cb:Disable()
        ui:Color(self.dotStopCorrRow.label, ui.COL.grey)
    end

    -- Survival
    ui:BindCheck(self.drainRow, buf.drainLifeSustain)
    ui:BindCheck(self.funnelRow, buf.healthFunnel)
    self.drainRow.slider:SetValue(buf.drainLifeHp or 0);       self.drainRow.slider.valText:SetText((buf.drainLifeHp or 0) .. "%")
    self.funnelRow.slider:SetValue(buf.healthFunnelPetHp or 0); self.funnelRow.slider.valText:SetText((buf.healthFunnelPetHp or 0) .. "%")
    self.funnelSelfRow.slider:SetValue(buf.healthFunnelHpMin or 0); self.funnelSelfRow.slider.valText:SetText((buf.healthFunnelHpMin or 0) .. "%")
    ui:SliderEnable(self.drainRow.slider, self:KnowsSpell("Drain Life") and buf.drainLifeSustain)
    local funnelOn = self:KnowsSpell("Health Funnel") and buf.healthFunnel
    ui:SliderEnable(self.funnelRow.slider, funnelOn)
    ui:SliderEnable(self.funnelSelfRow.slider, funnelOn)
end

-- Open the shared window for this class.
M.OpenConfig = function(mod)
    if not Aegis_SBR_UI then
        Aegis_SBR:Throttle("UI not ready yet, try again in a moment.")
        return
    end
    Aegis_SBR_UI:Toggle()
end
