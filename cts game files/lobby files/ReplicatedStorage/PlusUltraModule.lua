-- Script path: game:GetService("ReplicatedStorage").PlusUltraModule
-- Decompile time: 11.46 ms

local u0 = {
    Common = {{"FT", "hull", "turret"}},
    Uncommon = {{"Char 2C", "hull"}},
    Rare = {
        {"TOG II*", "hull", "turret"},
        {"Dragoon 300 \"Free Wifi\"", "hull"},
        {"KV-225", "hull"},
        {"TURM III", "hull"},
    },
    Epic = {
        {"Jeek", "hull"},
        {"Yoyota HMMWV", "hull"},
        {"Trackedauro", "hull"},
        {"Centurion AVRE", "hull", "turret"},
        {"165mm Demolition Charge Projector", "gun"},
        {"TOW", "turret"},
        {"IS-7", "hull", "turret"},
        {"Battlepass Waffle", "hull"},
        {"TURM III", "turret"},
        {"T95 Superheavy", "hull", new = true},
        {"155mm Freedom VII", "gun", new = true},
    },
    Legendary = {
        {"Black Night", "hull", "turret"},
        {"TKX-90", "hull", "turret"},
        {"Contender A1", "hull"},
        {"2K22M1", "turret"},
        {"XT3R  Faux LEP", "hull", "turret"},
        {"Object 787", "turret"},
        {"T-64A (Welded)", "turret"},
        {"T-64BV Mod.1985 (Zaslin)", "hull"},
        {"XT4 Fyxen", "hull"},
    },
    Mythical = {
        {"Object 148 Prototype", "hull"},
        {"H-2 Ares Jupiter", "gun"},
        {"CATTB", "hull", "turret"},
        {"Contender A1", "turret"},
        {"OCTOPUS", "turret"},
    },
}
local u110 = {}
local u111 = {hull = "1", turret = "2", gun = "3"}

local function pool(a1) -- Line: 68; upvalues: u111 (val)
    local v1, v2
    local v3 = {}

    for i, v in ipairs(a1) do
        v1 = v[1]
        v2 = #v

        for i2 = 2, v2 do
            if not u111[v[i2]] then
                warn((("[PlusUltraModule] %*: unknown part \"%*\" (use hull, turret or gun)"):format(v1, v[i2])))
            end
        end

        for i3, j in ipairs({"hull", "turret", "gun"}) do
            if table.find(v, j, 2) then
                table.insert(v3, u111[j] .. v1)
            end
        end
    end

    return v3
end

for k, v in pairs(u0) do
    u110[k] = function() -- Line: 87; upvalues: pool (val), v (val)
        return (pool(v))
    end
end

function u110.news() -- Line: 93; upvalues: u0 (val)
    local v1 = {}

    for k, v in pairs(u0) do
        for i, i2 in ipairs(v) do
            if i2.new then
                table.insert(
                    v1,
                    {key = k .. "/" .. i2[1], crate = k, name = i2[1]}
                )
            end
        end
    end

    return v1
end

function u110.retrieveAvailable(a1) -- Line: 105; upvalues: u110 (val)
    local gunmodules, hullmodules, turretmodules, v1
    local v2 = u110[a1]()
    local v3 = {}
    local v4 = {}

    for k, v in next, v2 do
        if v:sub(0, 1) == "1" then
            hullmodules = _G.dataslots.inventory.hullmodules
            v1 = #v

            if hullmodules[v:sub(2, v1)] then
                table.insert(v4, v)
            else
                table.insert(v3, v)
            end
        elseif v:sub(0, 1) == "2" then
            turretmodules = _G.dataslots.inventory.turretmodules
            v1 = #v

            if turretmodules[v:sub(2, v1)] then
                table.insert(v4, v)
            else
                table.insert(v3, v)
            end
        elseif v:sub(0, 1) == "3" then
            gunmodules = _G.dataslots.inventory.gunmodules
            v1 = #v

            if gunmodules[v:sub(2, v1)] then
                table.insert(v4, v)
            else
                table.insert(v3, v)
            end
        end
    end

    return v3, v4
end

return u110