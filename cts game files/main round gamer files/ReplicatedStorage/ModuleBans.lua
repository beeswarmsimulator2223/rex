-- Script path: game:GetService("ReplicatedStorage").ModuleBans
-- Decompile time: 86.98 ms

local u0 = {
    MAX = 100,
    ATTR = "custom_bans",
    SEP = "\n",
    KEY_MAX = 66,
    CATALOGUE = "ModuleBanCatalogue",
    SET = "ModuleBanSet",
    ALWAYS_PUBLIC = {["AFG MK 1"] = true},
    NEVER_PUBLIC = {["Object Lisoped"] = true},
}
local u11 = {"h", "t", "g"}
u0.CATS = u11
u0.LABELS = {h = "Hull", t = "Turret", g = "Gun"}

function u0.label(a1) -- Line: 23; upvalues: u0 (val)
    if type(a1) ~= "table" then
        return ""
    end

    if a1.s then
        return "Support"
    end

    return u0.LABELS[a1.c] or ""
end

function u0.attrs(a1) -- Line: 33
    return type(a1) == "table"
        and type(a1.metadata) == "table"
            and not (type(a1.metadata.attributes) ~= "table") and a1.metadata.attributes
        or nil
end

function u0.key(a1, a2) -- Line: 38
    return a1 .. ":" .. a2
end

function u0.split(a1) -- Line: 42
    if type(a1) ~= "string" then
        return nil, nil
    end

    return string.match(a1, "^([htg]):(.+)$")
end

function u0.publicDealer(a1) -- Line: 49
    if type(a1) ~= "string" then
        return false
    end

    local v1 = (string.lower(a1):gsub("^%s+", "")):gsub("%s+$", "")

    if v1 ~= "" and v1 ~= "ws" and v1 ~= "weapon system" then
        return not string.find(v1, "dev", 1, true)
    end

    return false
end

function u0.isSupport(a1) -- Line: 60
    if not a1 then
        return false
    end

    if not a1.support
        and not a1.heli
        and not a1.plane
        and not a1.supporttype
        and a1.Dealer ~= "Support" then
        return false
    end

    return true
end

local function text(a1) -- Line: 65
    if type(a1) == "string" then
        return a1
    end

    if type(a1) == "number" then
        return (tostring(a1))
    end

    return nil
end

function u0.catalogue(a1, a2, a3) -- Line: 75; upvalues: u11 (val), u0 (val)
    local DisplayName, Era, ImageId, Nation, Rarity, attributes_2, v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = {a1, a2, a3}
    local v8 = nil
    local v9 = nil

    for i, j in v7, v8, v9 do
        v5 = u11[i]

        if type(j) == "table" then
            v1 = nil
            v2 = nil

            for k, n in j, v1, v2 do
                attributes_2 = type(n) == "table"
                    and type(n.metadata) == "table"
                        and not (type(n.metadata.attributes) ~= "table")
                            and n.metadata.attributes
                    or nil

                if type(k) == "string" then
                    v3 = #k + 2

                    if not (u0.KEY_MAX < v3) and attributes_2 and not u0.NEVER_PUBLIC[k] then
                        if u0.publicDealer(attributes_2.Dealer) or u0.ALWAYS_PUBLIC[k] then
                            if v5 ~= "t" or not attributes_2.TD then
                                DisplayName = attributes_2.DisplayName
                                v3 = if type(DisplayName) ~= "string" then
                                    if type(DisplayName) ~= "number" then nil else tostring(DisplayName)
                                else
                                    DisplayName
                                v4 = {k = u0.key(v5, k), c = v5, n = k}
                                v4.d = v3 and not (v3 == "") and v3 or k
                                v4.t = tonumber(attributes_2.Tier) or 1
                                Nation = attributes_2.Nation
                                v4.na = (if type(Nation) ~= "string" then
                                    if type(Nation) ~= "number" then nil else tostring(Nation)
                                else
                                    Nation)
                                    or ""
                                Era = attributes_2.Era
                                v4.e = (if type(Era) ~= "string" then
                                    if type(Era) ~= "number" then nil else tostring(Era)
                                else
                                    Era)
                                    or ""
                                ImageId = attributes_2.ImageId
                                v4.i = (if type(ImageId) ~= "string" then
                                    if type(ImageId) ~= "number" then nil else tostring(ImageId)
                                else
                                    ImageId)
                                    or ""
                                Rarity = attributes_2.Rarity
                                v4.r = (if type(Rarity) ~= "string" then
                                    if type(Rarity) ~= "number" then nil else tostring(Rarity)
                                else
                                    Rarity)
                                    or ""
                                v4.s = not (v5 ~= "h")
                                    and (if not attributes_2 then
                                        false
                                    else
                                        if attributes_2.support then
                                            true
                                        else
                                            if attributes_2.heli then
                                                true
                                            else
                                                if attributes_2.plane then
                                                    true
                                                else
                                                    if attributes_2.supporttype then
                                                        true
                                                    else
                                                        not (attributes_2.Dealer ~= "Support"))
                                    or nil

                                table.insert(v6, v4)
                            end
                        end
                    end
                end
            end
        end
    end

    table.sort(
        v6,
        function(a1, a2) -- Line: 108
            if a1.c ~= a2.c then
                return a1.c < a2.c
            end

            if a1.t ~= a2.t then
                return a1.t < a2.t
            end

            local v1 = string.lower(a1.d)
            local v2 = string.lower(a2.d)

            if v1 ~= v2 then
                return v1 < v2
            end

            return a1.n < a2.n
        end
    )

    return v6
end

function u0.validSet(a1) -- Line: 124
    local v1 = {}

    for i, j in a1 do
        v1[j.k] = true
    end

    return v1
end

function u0.decode(a1) -- Line: 132; upvalues: u0 (val)
    local v1 = {}

    if type(a1) == "string" and a1 ~= "" then
        for i in string.gmatch(a1, "[^" .. u0.SEP .. "]+") do
            table.insert(v1, i)
        end

        return v1
    end

    return v1
end

function u0.encode(a1) -- Line: 143; upvalues: u0 (val)
    if type(a1) == "table" and #a1 ~= 0 then
        return table.concat(a1, u0.SEP)
    end

    return nil
end

function u0.sanitize(a1, a2) -- Line: 150; upvalues: u0 (val)
    if type(a1) == "string" then
        a1 = u0.decode(a1)
    end

    if type(a1) ~= "table" then
        return {}
    end

    local v1 = {}
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        if type(j) == "string"
            and not (u0.KEY_MAX < #j)
            and not v2[j]
            and u0.split(j)
            and not string.find(j, u0.SEP, 1, true) then
            if v5 and not v5[j] then
                continue
            end

            v2[j] = true
            table.insert(v1, j)

            if u0.MAX <= #v1 then
                break
            end
        end
    end

    table.sort(v1)

    return v1
end

function u0.toSet(a1) -- Line: 178
    local v1 = {}

    if type(a1) == "table" then
        for i, j in a1 do
            if type(j) == "string" then
                v1[j] = true
            end
        end
    end

    return v1
end

function u0.slotModules(a1, a2, a3, a4, a5, a6) -- Line: 190; upvalues: u0 (val)
    local v1 = {}

    if type(a2) ~= "string" then
        return v1
    end

    table.insert(v1, (u0.key("h", a2)))

    local v2 = a5 and a5[a2]
    local attributes_2 = type(v2) == "table"
        and type(v2.metadata) == "table"
            and not (type(v2.metadata.attributes) ~= "table") and v2.metadata.attributes
        or nil

    if a1 ~= "slot5"
        and not (if not attributes_2 then
            false
        else
            if attributes_2.support then
                true
            else
                if attributes_2.heli then
                    true
                else
                    if attributes_2.plane then
                        true
                    else
                        if attributes_2.supporttype then
                            true
                        else
                            not (attributes_2.Dealer ~= "Support")) then
        local v3 = a6

        if v3 then
            v3 = false

            if type(a3) == "string" then
                v3 = a6[a3]
            end
        end

        local attributes_4 = type(v3) == "table"
            and type(v3.metadata) == "table"
                and not (type(v3.metadata.attributes) ~= "table")
                    and v3.metadata.attributes
            or nil

        if not attributes_2 then
            if type(a3) == "string" then
                table.insert(v1, (u0.key("t", a3)))
            end
        elseif not attributes_2.TD and type(a3) == "string" then
            table.insert(v1, (u0.key("t", a3)))
        end

        local Weapon = attributes_4 and attributes_4.Weapon

        if type(Weapon) == "string" then
            table.insert(v1, (u0.key("g", Weapon)))
            return v1
        end

        if type(a4) == "string" then
            table.insert(v1, (u0.key("g", a4)))
        end

        return v1
    end

    return v1
end

function u0.bannedIn(a1, a2) -- Line: 213
    if type(a1) == "table" and next(a1) ~= nil then
        for i, j in a2 do
            if a1[j] then
                return j
            end
        end

        return nil
    end

    return nil
end

function u0.displayName(a1, a2, a3, a4) -- Line: 225; upvalues: u0 (val)
    local v1, v2 = u0.split(a1)

    if not v1 then
        return (tostring(a1))
    end

    local v3 = not (v1 ~= "h") and a2 or not (v1 ~= "t") and a3 or a4
    local v4 = false

    if type(v3) == "table" then
        v4 = v3[v2]
    end

    local attributes_2 = type(v4) == "table"
        and type(v4.metadata) == "table"
            and not (type(v4.metadata.attributes) ~= "table") and v4.metadata.attributes
        or nil
    v3 = attributes_2

    if v3 then
        local DisplayName = attributes_2.DisplayName
        v3 = if type(DisplayName) ~= "string" then
            if type(DisplayName) ~= "number" then nil else tostring(DisplayName)
        else
            DisplayName
    end

    if v3 and v3 ~= "" then
        return v3
    end

    return v2
end

return u0