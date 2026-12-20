-- Script path: game:GetService("ReplicatedStorage").GarageCatalog
-- Decompile time: 16.61 ms

local v1
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u10 = {STORE = "GarageCatalog", LIVE = "GarageCatalogLive"}
local u13 = {[9888471444] = 9888455725}
u10.UNLOCK = {
    Kills = "kills",
    Deaths = "deaths",
    SecondsPlayed = "secondsplayed",
    Assists = "assists",
    Wins = "wins",
    Losses = "losses",
    XP = "xp",
}

function u10.key() -- Line: 26; upvalues: u13 (val)
    return (tostring(u13[game.PlaceId] or 6608498361))
end

function u10.valid(a1) -- Line: 30
    local v1 = false

    if typeof(a1) == "table" then
        v1 = false

        if typeof(a1.paints) == "table" then
            v1 = typeof(a1.decors) == "table"
        end
    end

    return v1
end

local function index(a1) -- Line: 34
    local v1
    local v2 = {ver = tonumber(a1.ver) or 0}
    v2.paints = {}
    v2.decors = {}
    v2.paint = {}
    v2.decor = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1.paints, v3, v4 do
        if typeof(j) == "table"
            and typeof(j.n) == "string"
            and not v2.paint[j.n] then
            v1 = {name = j.n}
            v1.camo = typeof(j.img) == "string"
            v1.image = not (typeof(j.img) ~= "string") and j.img or nil
            v1.rgb = not (typeof(j.rgb) ~= "table") and j.rgb or nil
            v1.lock = j.lock == true
            v1.buy = j.buy == true
            v1.price = tonumber(j.p)
            v1.show = j.show == true

            if v1.camo or v1.rgb then
                v2.paint[j.n] = v1
                table.insert(v2.paints, v1)
            end
        end
    end

    v3 = nil
    v4 = nil

    for k, n2 in a1.decors, v3, v4 do
        if typeof(n2) == "table"
            and typeof(n2.n) == "string"
            and not v2.decor[n2.n] then
            v1 = {name = n2.n}
            v1.price = tonumber(n2.p)
            v1.stat = not (typeof(n2.s) ~= "string") and n2.s or nil
            v1.need = tonumber(n2.need)
            v2.decor[n2.n] = v1

            table.insert(v2.decors, v1)
        end
    end

    return v2
end

local u28 = index(require(script:WaitForChild("Baked")))
local u29 = {}

function u10.get()
    -- Line: 74
    -- upvalues: ReplicatedStorage (val), u10 (val), u29 (val), HttpService (val), index (val), u28 (val)
    local v1 = ReplicatedStorage:FindFirstChild(u10.LIVE)
    local Value = v1 and v1:IsA("StringValue") and v1.Value or ""

    if Value ~= u29.raw then
        u29.raw = Value
        u29.cat = nil

        if Value ~= "" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, Value)

            if success and u10.valid(err) then
                u29.cat = index(err)
            end
        end
    end

    return u29.cat or u28
end

function u10.paint(a1) -- Line: 90; upvalues: u10 (val)
    return not (typeof(a1) ~= "string") and u10.get().paint[a1] or nil
end

function u10.decor(a1) -- Line: 94; upvalues: u10 (val)
    return not (typeof(a1) ~= "string") and u10.get().decor[a1] or nil
end

local function misc(a1, a2) -- Line: 98
    local inventory = false

    if typeof(a1) == "table" then
        inventory = a1.inventory
    end

    local misctbl = false

    if typeof(inventory) == "table" then
        misctbl = inventory.misctbl
    end

    local v1 = false

    if typeof(misctbl) == "table" then
        v1 = misctbl[if not a2 then "misc1" else "misc2"]
    end

    return not (typeof(v1) ~= "table") and v1 or nil
end

function u10.owns(a1, a2) -- Line: 105
    if not a2.lock then
        return true
    end

    local camo = a2.camo
    local inventory = false

    if typeof(a1) == "table" then
        inventory = a1.inventory
    end

    local misctbl = false

    if typeof(inventory) == "table" then
        misctbl = inventory.misctbl
    end

    local v1 = false

    if typeof(misctbl) == "table" then
        v1 = misctbl[if not camo then "misc1" else "misc2"]
    end

    local v2 = not (typeof(v1) ~= "table") and v1 or nil
    local v3 = false

    if v2 ~= nil then
        v3 = table.find(v2, a2.name) ~= nil
    end

    return v3
end

function u10.paints(a1, a2) -- Line: 114; upvalues: u10 (val)
    local camo, v1
    local v2 = {}
    local paints = u10.get().paints
    local v3 = nil
    local v4 = nil

    for i, j in paints, v3, v4 do
        camo = j.camo

        if camo == (a2 == true) then
            if j.lock then
                v1 = u10.owns(v5, j)

                if v1 or j.buy then
                    table.insert(
                        v2,
                        {
                            name = j.name,
                            rgb = j.rgb,
                            image = j.image,
                            locked = not v1,
                            price = j.price,
                        }
                    )
                end
            elseif j.show then
                table.insert(
                    v2,
                    {name = j.name, rgb = j.rgb, image = j.image}
                )
            end
        end
    end

    return v2
end

function u10.buyable(a1, a2) -- Line: 132; upvalues: u10 (val)
    local v1 = u10.paint(a2)

    if v1
        and v1.lock
        and v1.buy
        and v1.price
        and 0 <= v1.price
        and not u10.owns(a1, v1) then
        return v1
    end

    return nil
end

return u10