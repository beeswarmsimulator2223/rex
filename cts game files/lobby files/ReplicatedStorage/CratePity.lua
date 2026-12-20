-- Script path: game:GetService("ReplicatedStorage").CratePity
-- Decompile time: 6.41 ms

local u0 = {
    SOFT_START = 740,
    HARD = 900,
    STEP = 0.006,
    TIERS = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical"},
}
local u11 = {}

for i, v in ipairs(u0.TIERS) do
    u11[v] = true
end

function u0.isTier(a1) -- Line: 22; upvalues: u11 (val)
    return u11[a1] == true
end

function u0.enabled() -- Line: 26
    return script:GetAttribute("Enabled") ~= false
end

function u0.chance(a1, a2) -- Line: 32; upvalues: u0 (val)
    local v1 = tonumber(a1) or 0

    if v1 ~= v1 or v1 < 0 then
        v1 = 0
    end

    if v1 > 1 then
        v1 = 1
    end

    if u0.HARD <= a2 then
        return 1
    end

    if u0.SOFT_START <= a2 then
        return (math.min(1, v1 + u0.STEP * (a2 - u0.SOFT_START + 1)))
    end

    return v1
end

local function clean(a1) -- Line: 43; upvalues: u0 (val)
    local v1 = tonumber(a1)

    if v1 and v1 == v1 and not (v1 < 0) then
        return (math.min(math.floor(v1), u0.HARD - 1))
    end

    return 0
end

function u0.fix(a1) -- Line: 51; upvalues: u0 (val)
    local v1, v2
    local cratePity_2 = not (type(a1.cratePity) ~= "table") and a1.cratePity or {}
    local v3 = {}

    for i, v in ipairs(u0.TIERS) do
        v2 = tonumber(cratePity_2[v])
        v1 = if not v2 or v2 ~= v2 then
            0
        else
            if not (v2 < 0) then math.min(math.floor(v2), u0.HARD - 1) else 0
        v3[v] = v1
    end

    a1.cratePity = v3

    return v3
end

function u0.get(a1, a2) -- Line: 61; upvalues: u0 (val)
    local v1 = tonumber(a1 and a1[a2])

    if v1 and v1 == v1 and not (v1 < 0) then
        return (math.min(math.floor(v1), u0.HARD - 1))
    end

    return 0
end

function u0.roll(a1, a2, a3, a4) -- Line: 67; upvalues: u0 (val), u11 (val)
    if u0.enabled() and u11[a2] then
        local v1 = tonumber(a1[a2])
        local v2 = (if not v1 or v1 ~= v1 then
            0
        else
            if not (v1 < 0) then math.min(math.floor(v1), u0.HARD - 1) else 0)
            + 1

        if a4() < u0.chance(a3, v2) then
            a1[a2] = 0
            return true
        end

        a1[a2] = v2

        return false
    end

    return a4() < u0.chance(a3, 1)
end

function u0.settle(a1, a2) -- Line: 83; upvalues: u0 (val)
    for i, v in ipairs(u0.TIERS) do
        if (a2(v)) <= 0 then
            a1[v] = 0
        end
    end

    return a1
end

function u0.pool(a1, a2) -- Line: 95
    local v1
    local v2 = {}
    local v3 = {}

    for i, v in ipairs(a1) do
        v1 = a2[tonumber((v:sub(1, 1)))]
        table.insert(v1 and v1[v:sub(2)] and v2 or v3, v)
    end

    return v2, v3
end

function u0.open(a1, a2, a3, a4, a5, a6, a7) -- Line: 107; upvalues: u0 (val)
    local v1 = 0

    if a3 and not (a6 <= 0) then
        local v2, v3, v4, v5, v6 = a1, a2, a3, a5, a7

        for i = 1, a4 do
            if u0.roll(v2, v3, v4, v5) then
                v1 = v1 + 1

                if (v6()) <= 0 then
                    break
                end
            end
        end

        return v1
    end

    return 0
end

function u0.average(a1) -- Line: 121; upvalues: u0 (val)
    local v1
    local v2 = 1
    local v3 = 0
    local HARD = u0.HARD

    for i = 1, HARD do
        v1 = u0.chance(a1, i)
        v3 = v3 + i * v2 * v1
        v2 = v2 * (1 - v1)
    end

    return v3
end

function u0.label(a1, a2) -- Line: 133; upvalues: u0 (val)
    if a2 then
        return "All ultra rares owned"
    end

    local HARD = u0.HARD
    local v1 = tonumber(a1)

    return (("Guaranteed\nultra rare in %*"):format(HARD - (if not v1 or v1 ~= v1 then 0 else if not (v1 < 0) then math.min(math.floor(v1), u0.HARD - 1) else 0)))
end

return u0