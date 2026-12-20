-- Script path: game:GetService("ReplicatedStorage").ModuleOrigin
-- Decompile time: 4.24 ms

local u0 = {UNSET = "Unspecified"}
local u2 = {
    Nation = {
        us = "United States",
        usa = "United States",
        ["u.s.a."] = "United States",
        ["united states"] = "United States",
        ["united sates"] = "United States",
        ["united states of america"] = "United States",
        uk = "United Kingdom",
        ["united kingdom"] = "United Kingdom",
        ["united kingdoms"] = "United Kingdom",
        ["great britain"] = "United Kingdom",
        britain = "United Kingdom",
        england = "United Kingdom",
        ussr = "Soviet Union",
        ["soviet union"] = "Soviet Union",
        ["soveit union"] = "Soviet Union",
        germany = "Germany",
        france = "France",
        italy = "Italy",
        japan = "Japan",
        ["japanese empire"] = "Japanese Empire",
        russia = "Russia",
        ukraine = "Ukraine",
        sweden = "Sweden",
        china = "China",
        israel = "Israel",
        indonesia = "Indonesia",
        indonesian = "Indonesia",
        ["outer heaven"] = "Outer Heaven",
        ["outen heaven"] = "Outer Heaven",
        fictional = "Fictional",
    },
    Era = {
        wwi = "WWI",
        ww1 = "WWI",
        ["world war 1"] = "WWI",
        interwar = "Interwar",
        wwii = "WWII",
        ww2 = "WWII",
        ["world war 2"] = "WWII",
        ["cold war"] = "Cold War",
        coldwar = "Cold War",
        contemporary = "Contemporary",
        contempmorary = "Contemporary",
        modern = "Contemporary",
        future = "Future",
    },
}
u0.ERAS = {"WWI", "Interwar", "WWII", "Cold War", "Contemporary", "Future"}
local u55 = {}

for i, v in ipairs(u0.ERAS) do
    u55[v] = i
end

local u68 = {}

local function trimmed(a1) -- Line: 67
    return ((a1:gsub("%s+", " ")):match("^%s*(.-)%s*$"))
end

function u0.canon(a1, a2) -- Line: 71; upvalues: u0 (val), u2 (val), u68 (val)
    if type(a2) ~= "string" then
        return u0.UNSET
    end

    local v1 = (a2:gsub("%s+", " ")):match("^%s*(.-)%s*$")

    if v1 == "" then
        return u0.UNSET
    end

    local v2 = v1:lower()
    local v3 = u2[a1] and u2[a1][v2]

    if v3 then
        return v3
    end

    v3 = a1 .. ":" .. v2

    if not u68[v3] then
        u68[v3] = v1
    end

    return u68[v3]
end

function u0.eraRank(a1) -- Line: 91; upvalues: u55 (val)
    return u55[a1]
end

function u0.latestEra(a1) -- Line: 95; upvalues: u0 (val), u55 (val)
    local v1, v2
    local v3 = nil
    local v4 = -1
    local v5 = {}
    local v6 = 0
    local v7 = nil

    for i, v in ipairs(a1) do
        v1 = u0.canon("Era", v)

        if v1 ~= u0.UNSET then
            if not v5[v1] then
                v5[v1] = true
                v6 = v6 + 1
                v7 = v1
            end

            v2 = u55[v1]

            if v2 and v4 < v2 then
                v3 = v1
                v4 = v2
            end
        end
    end

    if v3 then
        return v3
    end

    if v6 == 1 then
        return v7
    end

    return u0.UNSET
end

return u0