-- Script path: game:GetService("ReplicatedStorage").modifier_data
-- Decompile time: 7.75 ms

local v1, v2
local u0 = {100, 800, 3500, 4250, 7000, 10000, 14000, 36200, 47000, 58500, 70125, 85000}
local u13 = {"yen", "xp"}
local u17 = {}

for k, v in pairs({yen = 0.005, xp = 0.7}) do
    v1 = math.log(v)
    v2 = u0[1] / u0[12]
    u17[k] = v1 / math.log(v2)
end

local u30 = {
    LARP = {
        cl = 450,
        cl_c = "255, 205, 162",
        yen = 25000,
        xp = 375,
        desc = "Locked zoom",
        img = "rbxassetid://91151604154212",
    },
    FOG = {
        cl = 200,
        cl_c = "255, 249, 249",
        yen = 15000,
        xp = 220,
        desc = "Heavy fog",
        img = "rbxassetid://92262166011638",
    },
    NIGHT = {
        cl = 400,
        cl_c = "255, 249, 249",
        yen = 50000,
        xp = 820,
        desc = "Night time",
        img = "rbxassetid://96903876133971",
    },
    TERMINATORS = {
        cl = 750,
        cl_c = "255, 0, 0",
        yen = 105000,
        xp = 1500,
        desc = "Wave of Terminators",
        img = "rbxassetid://133876585961400",
        tiermin = 11,
    },
    ["SLOW MO"] = {
        cl = 200,
        cl_c = "255, 249, 249",
        yen = 45000,
        xp = 550,
        desc = "Lowered gravity and shell speed",
        img = "rbxassetid://87189944504551",
    },
    MIRROR = {
        cl = 400,
        cl_c = "255, 205, 162",
        yen = 55000,
        xp = 750,
        desc = "Enemy forces can copy your loadouts",
        img = "rbxassetid://88499960745604",
    },
    ["FREE WAVE"] = {
        cl = 0,
        cl_c = "255, 249, 249",
        yen = 0,
        xp = 0,
        desc = "Enemy forces forget how to spawn for a wave",
        img = "rbxassetid://92747059731812",
    },
    ["LOW GRAVITY"] = {
        cl = 400,
        cl_c = "255, 205, 162",
        yen = 80000,
        xp = 900,
        desc = "Heavily lowered gravity",
        img = "rbxassetid://108279587216591",
    },
    REINFORCEMENTS = {
        cl = 0,
        cl_c = "255, 249, 249",
        yen = 1000,
        xp = 50,
        desc = "Spawns an allied reinforcement every 3 waves (up to 3 can be spawned)",
        img = "rbxassetid://106021783671982",
    },
    CLOUDY = {
        cl = 100,
        cl_c = "255, 249, 249",
        yen = 10000,
        xp = 150,
        desc = "Overcast, cloudy skies",
        img = "rbxassetid://138092162043578",
        group = "WEATHER",
        weather = {"Cloudy", "Heavy"},
    },
    RAIN = {
        cl = 200,
        cl_c = "255, 249, 249",
        yen = 20000,
        xp = 300,
        desc = "Rainfall with distant thunder",
        img = "rbxassetid://103582595692469",
        group = "WEATHER",
        weather = {"Rain", "Light"},
    },
    ["HEAVY RAIN"] = {
        cl = 350,
        cl_c = "255, 249, 249",
        yen = 35000,
        xp = 480,
        desc = "Heavy rainfall with frequent thunder",
        img = "rbxassetid://137044091477209",
        group = "WEATHER",
        weather = {"Rain", "Heavy"},
    },
}
local u52 = {}

for k2, i in pairs(u30) do
    u52[k2] = (table.clone(i))
end

local function servertier() -- Line: 37
    local v1
    local v2 = tonumber((workspace:GetAttribute("highest_tier")))

    if v2 and v2 > 0 then
        return (math.clamp(math.floor(v2), 1, 12))
    end

    v2 = 0

    for i, v in ipairs(game:GetService("Players"):GetPlayers()) do
        v1 = tonumber((v:GetAttribute("fielded_tier"))) or tonumber((v:GetAttribute("brought_tier")))

        if v1 and v2 < v1 then
            v2 = v1
        end
    end

    return v2 > 0 and math.clamp(math.floor(v2), 1, 12) or 12
end

local function apply(a1) -- Line: 57; upvalues: u0 (val), u30 (val), u52 (val), u13 (val), u17 (val)
    local v1, v2, v3, v4
    local v5 = u0[a1] / u0[12]

    for k, v in pairs(u30) do
        v4 = u52[k]

        for i, i2 in ipairs(u13) do
            v1 = v[i2]

            if v1 then
                v2 = v5 ^ u17[i2]
                v3 = v1 > 0 and math.max(1, (math.floor(v1 * v2 + 0.5))) or 0
                v4[i2] = v3
            end
        end
    end
end

local u76 = nil
local v3 = servertier()

if v3 ~= u76 then
    u76 = v3
    apply(v3)
end

;(workspace:GetAttributeChangedSignal("highest_tier")):Connect(function()
    -- Line: 77
    -- upvalues: servertier (val), u76 (ref), apply (val)
    local v1 = servertier()

    if v1 ~= u76 then
        u76 = v1
        apply(v1)
    end
end)

task.spawn(function() -- Line: 91; upvalues: servertier (val), u76 (ref), apply (val)
    local v1

    while true do
        task.wait(0.25)

        v1 = servertier()

        if v1 ~= u76 then
            u76 = v1
            apply(v1)
        end
    end
end)

return u52