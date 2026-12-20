-- Script path: game:GetService("ReplicatedStorage").challenge_intel
-- Decompile time: 40.52 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u5 = {}
local v1 = Color3.fromRGB(184, 184, 184)
local u15 = Color3.fromRGB(120, 120, 120)
u5.BODY = v1
u5.LABEL = u15
u5.THREAT = {
    {name = "LOW", color = Color3.fromRGB(98, 255, 80)},
    {name = "MEDIUM", color = Color3.fromRGB(255, 214, 80)},
    {name = "HIGH", color = Color3.fromRGB(255, 137, 58)},
    {name = "EXTREME", color = Color3.fromRGB(255, 61, 61)},
}
u5.COLORS = {
    TERMINATORS = Color3.fromRGB(255, 65, 65),
    ELITE = Color3.fromRGB(255, 123, 28),
    QOPS = Color3.fromRGB(255, 6, 6),
    MORTARS = Color3.fromRGB(255, 174, 108),
    DEFUSAL = Color3.fromRGB(255, 91, 76),
    CAP = Color3.fromRGB(151, 130, 255),
    FINAL = Color3.fromRGB(255, 61, 61),
    FREEWAVE = Color3.fromRGB(95, 216, 172),
    REINFORCEMENTS = Color3.fromRGB(106, 203, 255),
    MIRROR = Color3.fromRGB(30, 179, 117),
}
u5.HOLOGRAM = Color3.fromRGB(96, 255, 176)

function u5.hex(a1) -- Line: 33
    return string.format("#%02x%02x%02x", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))
end

function u5.escape(a1) -- Line: 37
    return (((tostring(a1):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

local function rich(...) -- Line: 41
    local v1 = {}

    for i, v in ipairs({...}) do
        if type(v) ~= "table" then
            table.insert(
                v1,
                {text = v}
            )
        else
            table.insert(
                v1,
                {hl = true, text = v[1], color = v[2]}
            )
        end
    end

    return v1
end

local function rows(a1) -- Line: 55; upvalues: u15 (val)
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(
            v1,
            {text = v[1] .. "  ", color = u15}
        )

        if type(v[2]) ~= "table" then
            table.insert(
                v1,
                {text = v[2], color = v[3]}
            )
        else
            for i2, i3 in ipairs(v[2]) do
                table.insert(v1, i3)
            end
        end

        if i < #a1 then
            table.insert(
                v1,
                {text = "\n"}
            )
        end
    end

    return v1
end

local function paint(a1, a2) -- Line: 77
    for i, v in ipairs(a1) do
        if v.hl and not v.color then
            v.color = a2
        end
    end

    return a1
end

function u5.length(a1) -- Line: 87
    local v1 = 0

    for i, v in ipairs(a1) do
        v1 = v1 + #v.text
    end

    return v1
end

function u5.plaintext(a1) -- Line: 95
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(v1, v.text)
    end

    return table.concat(v1)
end

function u5.markup(a1, a2, a3) -- Line: 103; upvalues: u5 (val)
    local text, v1, v2, v3
    local v4 = {}
    local v5 = a2 or (1 / 0)
    local v6 = a2 == nil
    local v7 = a3

    for i, v in ipairs(a1) do
        text = v.text
        v2 = text
        v3 = ""

        if v5 < #text then
            v2 = text:sub(1, v5)
            v3 = text:sub(v5 + 1)
        end

        v5 = v5 - #v2
        v1 = u5.escape(v2)

        if not v6 and #v3 > 0 then
            v1 = v1 .. (v7 or "")
            v6 = true
        end

        if #v3 > 0 then
            v1 = v1
                .. ("<font transparency=\"1\"><stroke transparency=\"1\">%*</stroke></font>"):format((u5.escape(v3)))
        end

        if not v.color then
            table.insert(v4, v1)
        else
            table.insert(v4, (("<font color=\"%*\">%*</font>"):format(u5.hex(v.color), v1)))
        end
    end

    if not v6 then
        table.insert(v4, v7 or "")
    end

    return table.concat(v4)
end

local function comma(a1) -- Line: 143
    local v1, v2
    local v3 = tostring(a1)

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function listWaves(a1) -- Line: 160
    if #a1 == 1 then
        return (tostring(a1[1]))
    end

    local v1 = {}
    local v2 = #a1 - 1

    for i = 1, v2 do
        table.insert(v1, (tostring(a1[i])))
    end

    return (table.concat(v1, ", ")) .. " and " .. tostring(a1[#a1])
end

function u5.events(a1, a2) -- Line: 173; upvalues: rich (val), listWaves (val), u5 (val)
    local color, segs
    local v1 = a1 or {}
    local v2 = if not a2 or not a2.waves then
        if not a2 or not a2.waves then
            rich(
                "During a break the capture point can ",
                {"move to a new position"},
                ", with ",
                {(("+%*s"):format(30))},
                " added to that break. ",
                {"Get there first"},
                " or enemy forces drain your tickets."
            )
        else
            rich(
                "The capture point ",
                {"holds one position"},
                " for the whole run. Dig in and keep it covered."
            )
    else
        if #a2.waves > 0 then
            rich(
                "The capture point relocates before ",
                {
                    (("wave%* %*"):format(if not (#a2.waves > 1) then "" else "s", (listWaves(a2.waves)))),
                },
                ", with ",
                {(("+%*s"):format(30))},
                " added to that break. ",
                {"Get there first"},
                " or enemy forces drain your tickets."
            )
        else
            if not a2 or not a2.waves then
                rich(
                    "During a break the capture point can ",
                    {"move to a new position"},
                    ", with ",
                    {(("+%*s"):format(30))},
                    " added to that break. ",
                    {"Get there first"},
                    " or enemy forces drain your tickets."
                )
            else
                rich(
                    "The capture point ",
                    {"holds one position"},
                    " for the whole run. Dig in and keep it covered."
                )
    local v3 = {
        {
            key = "MORTARS",
            order = 40,
            title = "MORTARS",
            color = u5.COLORS.MORTARS,
            segs = rich(
                "The CEO sets up mortars around the map and they shell the point. ",
                {"Destroy every mortar"},
                " to end the barrage and bank ",
                {(("+%* tickets"):format(100))},
                "."
            ),
        },
        {
            key = "DEFUSAL",
            order = 41,
            title = "BOMB DEFUSAL",
            icon = "bombs",
            color = u5.COLORS.DEFUSAL,
            segs = rich(
                "Bombs are planted around the map on a timer. ",
                {"Hold at each site to defuse it"},
                ". A detonation ",
                {"costs your team tickets"},
                "."
            ),
        },
        {
            key = "CAP",
            order = 42,
            title = "CAP RELOCATION",
            icon = "cap",
            color = u5.COLORS.CAP,
            segs = v2,
        },
        {
            key = "FINAL",
            order = 43,
            title = "FINAL WAVE",
            color = u5.COLORS.FINAL,
            segs = rich(
                "The last wave fields the ",
                {"strongest enemy forces"},
                " on a ",
                {(("%*s"):format(400))},
                " timer. ",
                {"Destroy every one of them"},
                " to win the challenge."
            ),
        },
    }

    if v1.REINFORCEMENTS then
        table.insert(
            v3,
            {
                key = "REINFORCEMENTS",
                order = 51,
                title = "ALLIED REINFORCEMENTS",
                icon = "reinforcements",
                color = u5.COLORS.REINFORCEMENTS,
                segs = rich(
                    "An ",
                    {"allied tank"},
                    " is called in every ",
                    {(("%* waves"):format(3))},
                    ", up to ",
                    {(("%*"):format(3))},
                    " in total. They hold the point with you."
                ),
            }
        )
    end

    if v1.MIRROR then
        table.insert(
            v3,
            {
                key = "MIRROR",
                order = 52,
                title = "MIRRORED LOADOUTS",
                color = u5.COLORS.MIRROR,
                segs = rich(
                    "Enemy forces can ",
                    {"copy your team's loadouts"},
                    ". Bring something you know how to beat."
                ),
            }
        )
    end

    for i, v in ipairs(v3) do
        v.template = "info"
        segs = v.segs
        color = v.color

        for i2, i3 in ipairs(segs) do
            if i3.hl and not i3.color then
                i3.color = color
            end
        end
    end

    return v3
end

local u108 = {}
local v2 = {
    id = "Challenge1",
    name = "BASIC",
    qops = 0.05,
    pack = 2,
    yenmult = 21,
    color = Color3.fromRGB(215, 215, 215),
}
local v3 = {
    id = "Challenge2",
    name = "INTERMEDIATE",
    qops = 0.1,
    pack = 3,
    yenmult = 31,
    color = Color3.fromRGB(255, 205, 162),
}
local v4 = {
    id = "Challenge3",
    name = "INSANE",
    qops = 0.275,
    pack = 4,
    yenmult = 67,
    color = Color3.fromRGB(255, 80, 80),
}
u108[1] = v2
u108[2] = v3
u108[3] = v4

local function tryRequire(a1) -- Line: 297; upvalues: ReplicatedStorage (val)
    local v1 = ReplicatedStorage:FindFirstChild(a1)

    if not v1 then
        return nil
    end

    local success, err = pcall(require, v1)

    return success and err or nil
end

local function pct(a1) -- Line: 307
    local v1 = a1 * 100

    if v1 % 1 == 0 then
        return (("%*%%"):format(v1))
    end

    return (("%*%%"):format((math.floor(v1 * 10 + 0.5)) / 10))
end

local function ratio(a1, a2) -- Line: 315
    return (("%*x"):format((math.floor(a1 / a2 * 10 + 0.5)) / 10))
end

function u5.difficulties(a1)
    -- Line: 319
    -- upvalues: ReplicatedStorage (val), u108 (val), rich (val), rows (val), comma (val)
    local color, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local challenge_waves = ReplicatedStorage:FindFirstChild("challenge_waves")

    if challenge_waves then
        local success, err = pcall(require, challenge_waves)
        v1 = success and err or nil
    else
        v1 = nil
    end

    if not v1 then
        v1 = {}
    end

    local challenge_modifier_req = ReplicatedStorage:FindFirstChild("challenge_modifier_req")

    if challenge_modifier_req then
        local success_2, err_2 = pcall(require, challenge_modifier_req)
        v9 = success_2 and err_2 or nil
    else
        v9 = nil
    end

    if not v9 then
        v9 = {}
    end

    local challenge_crate_rewards = ReplicatedStorage:FindFirstChild("challenge_crate_rewards")

    if challenge_crate_rewards then
        local success_3, err_3 = pcall(require, challenge_crate_rewards)
        v14 = success_3 and err_3 or nil
    else
        v14 = nil
    end

    v14 = v14 and v14.amounts or {}
    local v15 = u108[1]
    local v16 = {}

    for i, v in ipairs(u108) do
        if v.id == a1 then
            v2 = i == 1
            color = v.color
            v3 = v1[v.id]
            v4 = v9[v.id] or {}

            if v2 or not v3 or not v1[v15.id] then
                v7 = {v3 and tostring(v3) or "?"}
                v7[2] = color
                v5 = rich(v7)
            else
                v5 = rich(
                    {tostring(v3), color},
                    ((" (+%* over Basic)"):format(v3 - v1[v15.id]))
                )
            end

            if not v2 then
                v8 = {}
                v11 = v.qops * 100
                v8[1] = if v11 % 1 ~= 0 then
                    ("%*%%"):format((math.floor(v11 * 10 + 0.5)) / 10)
                else
                    ("%*%%"):format(v11)
                v8[2] = color
                v6 = rich(
                    "up to ",
                    v8,
                    (" chance per wave (%* Basic), packs of up to "):format((("%*x"):format((math.floor(v.qops / v15.qops * 10 + 0.5)) / 10))),
                    {tostring(v.pack), color}
                )
            else
                v8 = {}
                v3 = v.qops * 100
                v8[1] = if v3 % 1 ~= 0 then
                    ("%*%%"):format((math.floor(v3 * 10 + 0.5)) / 10)
                else
                    ("%*%%"):format(v3)
                v8[2] = color
                v6 = rich(
                    "up to ",
                    v8,
                    " chance per wave, packs of up to ",
                    {tostring(v.pack), color}
                )
            end

            v7 = if not v2 then
                rich(
                    {("%* crates"):format(v14[v.id] or "?"), color},
                    ", ",
                    {
                        ("%*x"):format((math.floor(v.yenmult / v15.yenmult * 10 + 0.5)) / 10),
                        color,
                    },
                    " the yen of Basic"
                )
            else
                rich(
                    {("%* crates"):format(v14[v.id] or "?"), color},
                    " on completion"
                )
            v10 = {
                order = 30,
                template = "extra",
                key = ("DIFF_%*"):format(v.id),
                title = ("%* CHALLENGE"):format(v.name),
                color = v.color,
            }
            v11 = {}
            v12 = {
                "ELITES",
                (rich(
                    "packs of up to ",
                    {tostring(v.pack), color}
                )),
            }
            v13 = {
                "ENTRY",
                (rich(
                    {("%* modifiers"):format(v4.min or "?"), color},
                    ", ",
                    {("%* challenge level"):format((comma(v4.chal_req or 0))), color}
                )),
            }
            v11[1] = {"WAVES", v5}
            v11[2] = {"Q OPS", v6}
            v11[3] = v12
            v11[4] = v13
            v11[5] = {"REWARDS", v7}
            v10.segs = rows(v11)

            table.insert(v16, v10)
        end
    end

    return v16
end

local u131 = {}
u131.TERMINATORS = {order = 1, title = "TERMINATORS", threat = 4, color = u5.COLORS.TERMINATORS}
u131.ELITE = {order = 2, title = "ELITE UNITS", threat = 4, color = u5.COLORS.ELITE}
u131.QOPS = {order = 3, title = "Q OPS", threat = 3, color = u5.COLORS.QOPS}
u5.ENEMY = u131

function u5.enemies(a1) -- Line: 393
    local v1 = {"ELITE", "QOPS"}

    if (a1 or {}).TERMINATORS then
        table.insert(v1, 1, "TERMINATORS")
    end

    return v1
end

local function round(a1) -- Line: 405
    return (math.floor(a1 + 0.5))
end

local function calibre(a1) -- Line: 409
    if not a1 then
        return nil
    end

    if a1 >= 100 then
        return (("%*mm"):format((math.floor(a1 + 0.5))))
    end

    return (("%*mm"):format((math.floor(a1 * 10 + 0.5)) / 10))
end

local function armament(a1) -- Line: 421
    local v1
    local gun = a1.gun or {}
    local shells = gun.shells or {}
    local v2 = {}
    local reload = gun.reload and gun.reload <= 0.5
    local caliber = gun.caliber
    local v3 = if not caliber then
        nil
    else
        if not (caliber >= 100) then
            ("%*mm"):format((math.floor(caliber * 10 + 0.5)) / 10)
        else
            ("%*mm"):format((math.floor(caliber + 0.5)))

    if v3 then
        if reload then
            table.insert(v2, (("%* autocannon, rapid bursts"):format(v3)))
        elseif not gun.reload then
            table.insert(v2, (("%* gun"):format(v3)))
        else
            table.insert(v2, (("%* gun, %*s reload"):format(v3, (math.floor(gun.reload * 10 + 0.5)) / 10)))
        end
    end

    local v4 = nil
    local v5 = false
    local v6 = nil
    local v7 = a1

    for i, v in ipairs(shells) do
        if v.type == "ATGM" then
            v6 = v6 or v
        elseif v.type == "HE" or v.type == "HESH" then
            v5 = true

            if not v4 then
                v4 = v
            end
        elseif not v4 or v4.pen < v.pen then
            v4 = v
        end
    end

    if v4 and 0 < v4.pen then
        table.insert(v2, (("%* pens %*mm"):format(v4.type, (math.floor(v4.pen + 0.5)))))
    end

    if v5 and 120 <= (gun.caliber or 0) then
        table.insert(v2, "heavy HE")
    end

    if v7.atgm then
        local atgm = v7.atgm
        table.insert(v2, (("%*x %* missiles, %*mm pen"):format(atgm.count, atgm.type or "guided", (math.floor(atgm.pen + 0.5)))))
    elseif v6 then
        table.insert(v2, (("%* missiles, %*mm pen"):format(not (typeof(v6.atgm) ~= "string") and v6.atgm or "gun launched", (math.floor(v6.pen + 0.5)))))
    end

    if #v2 == 0 then
        return "Unknown"
    end

    for i2, i3 in ipairs(v2) do
        v1 = i3:sub(1, 1):upper()
        v2[i2] = v1 .. i3:sub(2)
    end

    return (table.concat(v2, ". ")) .. "."
end

local function armour(a1) -- Line: 480
    local armour = a1.armour or {}
    local v1 = {}

    if armour.hull then
        table.insert(v1, (("Hull %*"):format((tostring(armour.hull):gsub("%s", "")))))
    end

    if armour.turret then
        table.insert(v1, (("turret %*"):format((tostring(armour.turret):gsub("%s", "")))))
    end

    if #v1 ~= 0 then
        return (table.concat(v1, ", "))
            .. " (F/S/R)" .. (if not a1.aps then "" else ", APS fitted")
    end

    if a1.aps then
        return "APS fitted"
    end

    return nil
end

local function counter(a1, a2) -- Line: 499
    local gun = a2.gun or {}
    local v1 = {}
    local reload = gun.reload and gun.reload <= 0.5
    local v2 = a2.atgm ~= nil
    local pen = 0
    local v3 = false
    local _ipairs = ipairs
    local shells = gun.shells or {}
    local v4, v5 = a2, a1

    for i, v in _ipairs(shells) do
        if v.type == "ATGM" then
            v2 = true
        elseif v.type == "HE" or v.type == "HESH" then
            v3 = true
        elseif pen < v.pen then
            pen = v.pen
        end
    end

    if v2 then
        table.insert(v1, "Run an APS and keep hard cover between you and the launcher.")
    end

    if reload then
        table.insert(v1, "Keep your front to it and break contact, it shreds side plates.")
    end

    if pen >= 400 then
        table.insert(v1, "Fight it from the flank, it punches through frontal plates.")
    elseif pen >= 200 then
        table.insert(v1, "Angle your armour, its rounds only bite flat plates.")
    elseif pen > 0 then
        table.insert(v1, "Hold an angle, its shells bounce off sloped armour.")
    end

    if v3 and 150 <= (gun.caliber or 0) then
        table.insert(v1, "Stay at range and keep moving, one HE hit cripples you.")
    end

    if v4.aps then
        table.insert(v1, "It carries an APS, open with cannon fire, not missiles.")
    end

    v3 = {}

    for i2 = 1, (math.min(2, #v1)) do
        table.insert(v3, v1[i2])
    end

    if v5 == "TERMINATORS" then
        table.insert(v3, "They come as a whole wave, stay together.")
    elseif v5 == "ELITE" then
        table.insert(v3, "Drop them before the regular wave.")
    elseif v5 == "QOPS" then
        table.insert(v3, "Do not let them reach the point.")
    end

    return table.concat(v3, " ")
end

u5.WAVE_COLOR = Color3.fromRGB(170, 190, 210)

function u5.describeWave(a1, a2) -- Line: 559; upvalues: u5 (val), rows (val)
    return {
        template = "enemy",
        compact = true,
        title = "ENEMY UNIT",
        key = a1.key,
        order = 10 + (a2 or 0),
        color = u5.WAVE_COLOR,
        segs = rows({
            {"HULL", a1.hull or "?"},
            {"TURRET", a1.turret or "?"},
            {"GUN", a1.gun or "?"},
        }),
        model = a1.model,
    }
end

local function pctOf(a1) -- Line: 576
    return (("%*%%"):format((math.floor((a1 or 0) * 100 + 0.5))))
end

local function behaviour(a1) -- Line: 580
    if not a1 then
        return nil
    end

    local v1 = {}

    if not ((a1.reaction or 0) <= 0.05) or not ((a1.shoot or 0) <= 0.05) then
        table.insert(v1, (("%*s to react and %*s to fire"):format(math.floor((a1.reaction or 0) * 100 + 0.5) / 100, (math.floor((a1.shoot or 0) * 100 + 0.5)) / 100)))
    else
        table.insert(v1, "instant reactions")
    end

    table.insert(v1, (("%* accuracy"):format((("%*%%"):format((math.floor((a1.accuracy or 0) * 100 + 0.5)))))))

    if 0 < (a1.proximity or 0) then
        table.insert(v1, (("pre-aims the nearest enemy within %* studs, no line of sight needed"):format((math.floor(a1.proximity + 0.5)))))
    end

    if 0 < (a1.hold or 0) then
        table.insert(v1, (("keeps its turret on your last bearing for %*s"):format((math.floor(a1.hold + 0.5)))))
    end

    if not ((a1.stop or 0) <= 0) then
        table.insert(v1, (("stops to engage when hit %* of the time"):format((("%*%%"):format((math.floor((a1.stop or 0) * 100 + 0.5)))))))
    else
        table.insert(v1, "keeps moving under fire")
    end

    if 0.9 <= (a1.secondaries or 0) then
        table.insert(v1, "uses secondaries constantly")
    elseif 0 < (a1.secondaries or 0) then
        table.insert(v1, "uses secondaries")
    end

    return (if not a1.top then "Standard wave profile: " else "Highest possible difficulty: ")
        .. (table.concat(v1, ", ")) .. "."
end

function u5.describe(a1)
    -- Line: 620
    -- upvalues: u131 (val), u5 (val), armament (val), armour (val), behaviour (val), counter (val), rows (val)
    local kind = a1.kind
    local QOPS = u131[kind] or u131.QOPS
    local facts = a1.facts or {}
    local v1 = u5.THREAT[QOPS.threat]
    local v2 = a1.hull or "?"

    if not facts.heli then
        if a1.turret and a1.turret ~= a1.hull then
            v2 = v2 .. (" / %*"):format(a1.turret)
        end

        if a1.gun then
            v2 = v2 .. (" / %*"):format(a1.gun)
        end
    end

    local v3 = {}
    local v4 = {"THREAT", v1.name, v1.color}
    local v5 = {"ARMAMENT", (armament(facts))}
    v3[1] = v4
    v3[2] = {"UNIT", v2}
    v3[3] = v5
    v2 = armour(facts)

    if v2 then
        table.insert(
            v3,
            {"ARMOUR", v2}
        )
    end

    v2 = behaviour(a1.ai)

    if v2 then
        table.insert(
            v3,
            {"AI", v2}
        )
    end

    if kind == "TERMINATORS" or not v2 then
        table.insert(
            v3,
            {"COUNTER", counter(kind, facts)}
        )
    end

    return {
        template = "enemy",
        kind = kind,
        key = a1.key,
        order = QOPS.order,
        title = QOPS.title,
        color = QOPS.color,
        threat = QOPS.threat,
        segs = rows(v3),
        model = a1.model,
    }
end

return u5