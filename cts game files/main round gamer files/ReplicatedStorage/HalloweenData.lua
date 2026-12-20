-- Script path: game:GetService("ReplicatedStorage").HalloweenData
-- Decompile time: 16.35 ms

local u0 = {
    key = "halloween26",
    stateAttribute = "HalloweenState",
    accessAttribute = "HalloweenAccess",
    testers = {3568813486, 42609019},
    starts = 1792987200,
    ends = 1793595600,
}

function u0.now() -- Line: 19
    return workspace:GetServerTimeNow()
end

function u0.over() -- Line: 23; upvalues: u0 (val)
    return u0.ends <= (u0.now())
end

u0.images = {
    web = "rbxassetid://112979303040681",
    candy = "rbxassetid://94873202482791",
    button = "rbxassetid://100621935600867",
    Kill = "rbxassetid://133486069763300",
    Cap = "rbxassetid://84582973875495",
    Scout = "rbxassetid://114995013781481",
    Assist = "rbxassetid://136328318613896",
}
u0.camos = {
    ["Pumpkin Camo"] = "rbxassetid://83396413059588",
    ["Bonefield Camo"] = "rbxassetid://114942694188604",
    ["Witch Brew Camo"] = "rbxassetid://114974634935097",
    ["Candy Stripe Camo"] = "rbxassetid://127928667258416",
    ["Spectral Camo"] = "rbxassetid://119645172068680",
    ["Blood Moon Camo"] = "rbxassetid://140350560567159",
}
u0.pickups = {
    {name = "Candy Corn Shell", candy = 1, weight = 40, rarity = "Common"},
    {
        name = "Toffee Track Link",
        candy = 1,
        weight = 12,
        rarity = "Common",
        trail = 5,
    },
    {name = "Licorice Barrel", candy = 2, weight = 16, rarity = "Uncommon"},
    {name = "Gumdrop Mine", candy = 3, weight = 14, rarity = "Uncommon"},
    {name = "Jack-o'-Lantern", candy = 5, weight = 8, rarity = "Rare"},
    {
        name = "Haunted Crate",
        candy = 5,
        candyMax = 15,
        weight = 6,
        rarity = "Rare",
    },
    {name = "Will-o'-Wisp", candy = 15, weight = 3, rarity = "Epic"},
    {
        name = "Lost Soul",
        candy = 5,
        weight = 0,
        rarity = "Uncommon",
        note = "Drops from kills",
    },
    {
        name = "Golden Gobstopper",
        candy = 50,
        weight = 0,
        rarity = "Legendary",
        note = "Every 6 to 9 minutes",
    },
}
u0.special = "Shades-o'-Lantern"
u0.hints = {
    ["Candy Corn Shell"] = "Drive into them on the map",
    ["Toffee Track Link"] = "Follow a trail to grab five at once",
    ["Licorice Barrel"] = "Drive into them on the map",
    ["Gumdrop Mine"] = "Drive into them on the map",
    ["Jack-o'-Lantern"] = "Drive into them on the map",
    ["Haunted Crate"] = "Drive into them for 5 to 15 candy each",
    ["Will-o'-Wisp"] = "Rare, grab one whenever you see it",
    ["Lost Soul"] = "Destroy a tank, then grab the soul it drops",
    Kill = "Destroy enemy tanks in battles or PvE",
    Assist = "Help a teammate destroy a tank",
    Cap = "Capture points in battles",
    Scout = "Scout enemy players",
}
u0.rarity = {
    Common = Color3.fromRGB(200, 200, 200),
    Uncommon = Color3.fromRGB(36, 167, 117),
    Rare = Color3.fromRGB(32, 131, 197),
    Epic = Color3.fromRGB(122, 105, 209),
    Legendary = Color3.fromRGB(255, 213, 0),
    Mythical = Color3.fromRGB(234, 46, 46),
}
u0.squares = {
    {stat = "Candy Corn Shell", goal = 15, text = "Collect 15 Candy Corn Shells"},
    {stat = "Kill", goal = 10, text = "Destroy 10 enemy vehicles"},
    {stat = "Toffee Track Link", goal = 15, text = "Collect 15 Toffee Track Links"},
    {stat = "Cap", goal = 3, text = "Capture 3 points"},
    {stat = "Licorice Barrel", goal = 5, text = "Collect 5 Licorice Barrels"},
    {stat = "Gumdrop Mine", goal = 5, text = "Collect 5 Gumdrop Mines"},
    {stat = "Assist", goal = 8, text = "Assist in destroying 8 vehicles"},
    {stat = "Jack-o'-Lantern", goal = 3, text = "Collect 3 Jack-o'-Lanterns"},
    {stat = "Scout", goal = 6, text = "Scout 6 players"},
    {stat = "Candy Corn Shell", goal = 35, text = "Collect 35 Candy Corn Shells"},
    {stat = "Kill", goal = 20, text = "Destroy 20 enemy vehicles"},
    {stat = "Lost Soul", goal = 5, text = "Collect 5 Lost Souls"},
    {free = true, text = "Free square"},
    {stat = "Haunted Crate", goal = 3, text = "Collect 3 Haunted Crates"},
    {stat = "Toffee Track Link", goal = 40, text = "Collect 40 Toffee Track Links"},
    {stat = "Licorice Barrel", goal = 15, text = "Collect 15 Licorice Barrels"},
    {stat = "Cap", goal = 10, text = "Capture 10 points"},
    {stat = "Will-o'-Wisp", goal = 2, text = "Collect 2 Will-o'-Wisps"},
    {stat = "Jack-o'-Lantern", goal = 8, text = "Collect 8 Jack-o'-Lanterns"},
    {stat = "Assist", goal = 20, text = "Assist in destroying 20 vehicles"},
    {stat = "Candy Corn Shell", goal = 60, text = "Collect 60 Candy Corn Shells"},
    {stat = "Gumdrop Mine", goal = 15, text = "Collect 15 Gumdrop Mines"},
    {stat = "Kill", goal = 35, text = "Destroy 35 enemy vehicles"},
    {stat = "Lost Soul", goal = 15, text = "Collect 15 Lost Souls"},
    {stat = "Haunted Crate", goal = 6, text = "Collect 6 Haunted Crates"},
}
u0.rows = {
    {kind = "title", id = "Trick or Tread"},
    {kind = "decor", id = "Witching Hat"},
    {kind = "camo", id = "Candy Stripe Camo"},
    {kind = "decor", id = "Haunted Candles"},
    {kind = "title", id = "Night Crawler"},
}
u0.cols = {
    {kind = "camo", id = "Bonefield Camo"},
    {kind = "decor", id = "Tombstone"},
    {kind = "camo", id = "Witch Brew Camo"},
    {kind = "decor", id = "Candy Bucket"},
    {kind = "title", id = "Ghost Driver"},
}
u0.full = {{kind = "camo", id = "Pumpkin Camo"}, {kind = "title", id = "Pumpkin King"}}
u0.bag = {
    {at = 50, kind = "crate", count = 3, up = 0},
    {at = 150, kind = "decor", id = "Soul Buddy"},
    {at = 300, kind = "camo", id = "Spectral Camo"},
    {at = 500, kind = "crate", count = 5, up = 1},
    {at = 750, kind = "camo", id = "Blood Moon Camo"},
    {at = 1000, kind = "title", id = "Spooky"},
}

function u0.pickup(a1) -- Line: 149; upvalues: u0 (val)
    for i, v in ipairs(u0.pickups) do
        if v.name == a1 then
            return v
        end
    end

    return nil
end

u0.rarities = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical"}

function u0.crateRarity(a1, a2) -- Line: 161; upvalues: u0 (val)
    return u0.rarities[math.clamp((math.ceil(((tonumber(a1)) or 1) / 2)) + (a2 or 0), 1, #u0.rarities)]
end

function u0.crateFor(a1, a2, a3) -- Line: 168; upvalues: u0 (val)
    local v1 = a2

    if v1 then
        v1 = false

        if type(a2.cg) == "table" then
            v1 = a3 and a2.cg[a3]
        end
    end

    if type(v1) == "table" and v1.id then
        return {kind = "crate", id = v1.id, count = tonumber(v1.n) or 1}
    end

    return {
        kind = "crate",
        id = u0.crateRarity(a2 and a2.tier, a1.up),
        count = a1.count or 1,
    }
end

local u132 = nil

function u0.maxTier(a1) -- Line: 179; upvalues: u132 (ref)
    local _pairs_2, v1, v2

    if not u132 then
        local _ipairs, _pairs, attributes, err, success, v3
        u132 = {hullmodules = {}, turretmodules = {}, gunmodules = {}}
        local MODULE_LIST__DO_NOT_DELETE = (game:GetService("ServerStorage")):FindFirstChild("MODULE_LIST__DO_NOT_DELETE")

        for k, v in pairs({hullmodules = "hulls", turretmodules = "turrets", gunmodules = "guns"}) do
            v2 = MODULE_LIST__DO_NOT_DELETE and MODULE_LIST__DO_NOT_DELETE:FindFirstChild(v)
            _ipairs = ipairs

            for i, i2 in _ipairs(
                v2 and v2:GetChildren() or {}
            ) do
                success, err = pcall(require, i2)
                _pairs = pairs

                for k2, j in _pairs(
                    success and not (type(err) ~= "table") and err or {}
                ) do
                    attributes = false

                    if type(j) == "table" then
                        attributes = false

                        if type(j.metadata) == "table" then
                            attributes = j.metadata.attributes
                        end
                    end

                    v3 = false

                    if type(attributes) == "table" then
                        v3 = tonumber(attributes.Tier)
                    end

                    if v3 then
                        u132[k][k2] = v3
                    end
                end
            end
        end
    end

    local v4 = 1

    for k3, k4 in pairs(u132) do
        v2 = false

        if type(a1) == "table" then
            v2 = a1[k3]
        end

        _pairs_2 = pairs

        for k5, n in _pairs_2(
            not (type(v2) ~= "table") and v2 or {}
        ) do
            v1 = k4[n]

            if v1 and v4 < v1 then
                v4 = v1
            end
        end
    end

    return v4
end

u0.legacyCrates = {bag50 = "Rare", bag500 = "Epic"}

function u0.topUp(a1, a2) -- Line: 215; upvalues: u0 (val)
    local count, v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = a1

    for i, v in ipairs(u0.bag) do
        v4 = "bag" .. v.at
        v5 = u0.legacyCrates[v4]
        v2 = false

        if type(v7.got) == "table" then
            v2 = v7.got[v4]
        end

        if v.kind == "crate" and v5 and v2 then
            if type(v7.cg) ~= "table" or not v7.cg[v4] then
                v3 = u0.crateFor(
                    v,
                    {tier = v1}
                )
                v7.cg = not (type(v7.cg) ~= "table") and v7.cg or {}
                v7.cg[v4] = {id = v3.id, n = v3.count}
                count = not (v3.id ~= v5) and v3.count - 1 or v3.count

                if count > 0 then
                    table.insert(
                        v6,
                        {kind = "crate", id = v3.id, count = count}
                    )
                end
            end
        end
    end

    return v6
end

function u0.rewardName(a1) -- Line: 234
    if a1.kind == "title" then
        return "\"" .. a1.id .. "\" Title"
    end

    if a1.kind ~= "crate" then
        return a1.id
    end

    local v1 = a1.count or 1

    return v1 > 1 and v1 .. " " .. (tostring(a1.id)) .. " Crates"
        or (tostring(a1.id)) .. " Crate"
end

function u0.rewardKind(a1) -- Line: 244
    local v1 = {decor = "Decor", camo = "Camo", title = "Title", crate = "Crate"}
    return v1[a1.kind]
end

function u0.progress(a1, a2) -- Line: 249; upvalues: u0 (val)
    local v1 = u0.squares[a2]

    if v1.free then
        return 1, 1
    end

    local v2 = a1 and a1.s and tonumber(a1.s[v1.stat]) or 0

    return (math.min(v2, v1.goal)), v1.goal
end

function u0.done(a1, a2) -- Line: 258; upvalues: u0 (val)
    local v1, v2 = u0.progress(a1, a2)
    return v2 <= v1
end

function u0.cells(a1, a2) -- Line: 263
    local v1 = {}
    local v2, v3 = a1, a2

    for i = 1, 5 do
        table.insert(v1, not (v2 ~= "row") and (v3 - 1) * 5 + i or (i - 1) * 5 + v3)
    end

    return v1
end

function u0.lineDone(a1, a2, a3) -- Line: 271; upvalues: u0 (val)
    for i, v in ipairs(u0.cells(a2, a3)) do
        if not u0.done(a1, v) then
            return false
        end
    end

    return true
end

function u0.cardDone(a1) -- Line: 280; upvalues: u0 (val)
    local v1 = #u0.squares

    for i = 1, v1 do
        if not u0.done(a1, i) then
            return false
        end
    end

    return true
end

function u0.earned(a1) -- Line: 290; upvalues: u0 (val)
    local v1 = {}

    for i = 1, 5 do
        if u0.lineDone(a1, "row", i) then
            table.insert(
                v1,
                {"row" .. i, u0.rows[i], "Row " .. i}
            )
        end
    end

    for j = 1, 5 do
        if u0.lineDone(a1, "col", j) then
            table.insert(
                v1,
                {"col" .. j, u0.cols[j], "Column " .. j}
            )
        end
    end

    if u0.cardDone(a1) then
        for i2, v in ipairs(u0.full) do
            table.insert(
                v1,
                {"full" .. i2, v, "Full card"}
            )
        end
    end

    local v2 = a1 and tonumber(a1.candy) or 0

    for i3, k in ipairs(u0.bag) do
        if k.at <= v2 then
            table.insert(
                v1,
                {"bag" .. k.at, k, "Candy Bag"}
            )
        end
    end

    return v1
end

return u0