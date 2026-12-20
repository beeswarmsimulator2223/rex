-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Carousel.marqueeEligibility
-- Decompile time: 20.08 ms

local v1
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local SocialCommon = require(Parent.SocialCommon)
local Enums = require(SocialCarousel.Common.Enums)
local tileVisibility = require(script.Parent.tileVisibility)
local PresenceTypes = SocialCommon.Enums.PresenceTypes
local Tile = Enums.Tile

local function loopsLeft(a1, a2, a3) -- Line: 42; types: a1: string, a2: string, a3: table?
    if a3 == nil then
        return 2
    end

    local v1 = a3[a1 .. "\000" .. a2]

    if v1 == nil then
        return 2
    end

    return v1
end

local function storedLoopKeys(a1, a2) -- Line: 63; types: a1: table, a2: string
    local v1
    local v2 = a2 .. "\000"
    local v3 = {}

    for i in a1 do
        v1 = #v2

        if string.sub(i, 1, v1) == v2 then
            table.insert(v3, i)
        end
    end

    return v3
end

local function reconcileFriendPresence(a1, a2, a3)
    -- Line: 75
    -- upvalues: storedLoopKeys (val)
    -- types: a1: table, a2: string, a3: string?
    local v1 = storedLoopKeys(a1, a2)

    if a3 ~= nil and a3 ~= "" then
        local v2 = a2 .. "\000" .. a3
        local v3 = a1[v2] ~= nil

        for i, j in v1 do
            if j ~= v2 then
                a1[j] = nil
            end
        end

        if not v3 then
            a1[v2] = 2
        end

        return
    end

    for k, n in v1 do
        a1[n] = nil
    end
end

local function inGameLocation(a1) -- Line: 96; upvalues: Tile (val), PresenceTypes (val); types: a1: table
    if a1.tileType ~= Tile.Friend then
        return nil
    end

    local presence = a1.presence

    if presence ~= nil and presence.userPresenceType == PresenceTypes.InGame then
        local lastLocation = presence.lastLocation

        if lastLocation ~= nil and lastLocation ~= "" then
            return lastLocation
        end

        return nil
    end

    return nil
end

local function friendIdFromLoopKey(a1) -- Line: 111; types: a1: string
    local v1 = string.find(a1, "\000", 1, true)

    if v1 == nil then
        return nil
    end

    return (string.sub(a1, 1, v1 - 1))
end

local function isEligible(a1, a2, a3)
    -- Line: 160
    -- upvalues: Tile (val), PresenceTypes (val), tileVisibility (val)
    -- types: a1: table, a2: number, a3: table
    local v1

    if a1.tileType == Tile.Friend then
        local presence = a1.presence

        if presence == nil then
            v1 = false
        elseif presence.userPresenceType == PresenceTypes.InGame then
            local lastLocation = presence.lastLocation
            v1 = if lastLocation == nil then
                false
            else
                if lastLocation == "" then false else a1.subtitle == lastLocation
        else
            v1 = false
        end
    else
        v1 = false
    end

    if not v1 then
        return false
    end

    local presence_2 = a1.presence
    local lastLocation_2 = if presence_2 == nil then nil else presence_2.lastLocation

    if lastLocation_2 ~= nil then
        local v2
        local id = a1.id
        local loopsRemaining = a3.loopsRemaining

        if loopsRemaining ~= nil then
            local v3 = loopsRemaining[id .. "\000" .. lastLocation_2]
            v2 = if v3 ~= nil then v3 else 2
        else
            v2 = 2
        end

        if not (v2 <= 0) then
            return tileVisibility.isAtLeast70PercentVisible(a2, a3.canvasX, a3.containerWidth, a3.tileWidth, a3.gap)
        end
    end

    return false
end

local function scanRow(a1, a2, a3)
    -- Line: 177
    -- upvalues: isEligible (val)
    -- types: a1: table, a2: table, a3: string?
    local v1 = {}
    local v2 = nil

    if not a2.interacting and not a2.reducedMotion then
        local v3 = a3

        for i, v in ipairs(a1) do
            if v3 ~= nil and v2 == nil and v.id == v3 then
                v2 = i
            end

            if isEligible(v, i, v4) then
                table.insert(v1, i)
            end
        end

        return v1, v2
    end

    return v1, nil
end

local function leadingIndex(a1, a2) -- Line: 197; types: a1: table
    local v1 = #a1

    if v1 == 0 then
        return nil
    end

    if a2 == Enum.TextDirection.RightToLeft then
        return a1[v1]
    end

    return a1[1]
end

local function nextIndex(a1, a2, a3) -- Line: 209; types: a1: table, a2: number?
    local v1
    local v2 = #a1

    if v2 == 0 then
        return nil
    end

    if a2 == nil then
        local v3 = #a1

        if v3 == 0 then
            return nil
        end

        if a3 == Enum.TextDirection.RightToLeft then
            return a1[v3]
        end

        return a1[1]
    end

    if a3 ~= Enum.TextDirection.RightToLeft then
        for i, v in ipairs(a1) do
            if a2 < v then
                return v
            end
        end

        return a1[1]
    end

    for i2 = v2, 1, -1 do
        v1 = a1[i2]

        if v1 < a2 then
            return v1
        end
    end

    return a1[v2]
end

return {
    DEFAULT_LOOPS = 2,
    loopKey = function(a1, a2) -- Line: 38; types: a1: string, a2: string
        return a1 .. "\000" .. a2
    end,
    recordFinishedLoop = function(a1, a2, a3) -- Line: 54; types: a1: table, a2: string, a3: string
        local v1 = a2 .. "\000" .. a3
        local v2 = a1[v1]

        if v2 == nil then
            v2 = 2
        end

        a1[v1] = v2 - 1
    end,
    reconcileFriendPresence = reconcileFriendPresence,
    reconcilePresence = function(a1, a2)
        -- Line: 119
        -- upvalues: Tile (val), reconcileFriendPresence (val), PresenceTypes (val)
        -- types: a1: table, a2: table
        local id, lastLocation, presence, v1, v2, v3, v4
        local v5 = {}
        local v6 = a1

        for i, v in ipairs(a2) do
            if v.tileType == Tile.Friend then
                v5[v.id] = true
                id = v.id

                if v.tileType == Tile.Friend then
                    presence = v.presence

                    if presence == nil then
                        v2 = nil
                    elseif presence.userPresenceType == PresenceTypes.InGame then
                        lastLocation = presence.lastLocation
                        v2 = if lastLocation == nil then
                            nil
                        else
                            if lastLocation ~= "" then lastLocation else nil
                    else
                        v2 = nil
                    end
                else
                    v2 = nil
                end

                reconcileFriendPresence(v6, id, v2)
            end
        end

        local v7 = {}
        local v8 = nil
        local v9 = nil

        for i2 in v6, v8, v9 do
            v1 = string.find(i2, "\000", 1, true)

            if v1 ~= nil then
                v3 = v1 - 1
                v4 = string.sub(i2, 1, v3)
            else
                v4 = nil
            end

            if v4 ~= nil and v5[v4] ~= true then
                table.insert(v7, i2)
            end
        end

        for j, k in v7 do
            v6[k] = nil
        end
    end,
    isHoverEligible = function(a1) -- Line: 142; upvalues: Tile (val), PresenceTypes (val); types: a1: table
        if a1.tileType ~= Tile.Friend then
            return false
        end

        local presence = a1.presence

        if presence ~= nil and presence.userPresenceType == PresenceTypes.InGame then
            local lastLocation = presence.lastLocation

            if lastLocation ~= nil and lastLocation ~= "" and a1.subtitle == lastLocation then
                return true
            end

            return false
        end

        return false
    end,
    leadingEligible = function(a1, a2) -- Line: 237; upvalues: scanRow (val); types: a1: table, a2: table
        local v1
        local v2 = scanRow(a1, a2, nil)
        local direction = a2.direction
        local v3 = #v2

        if (if v3 ~= 0 then
            if direction ~= Enum.TextDirection.RightToLeft then v2[1] else v2[v3]
        else
            nil)
            == nil then
            return nil
        end

        return a1[v1].id
    end,
    resolveActiveTileId = function(a1, a2, a3) -- Line: 249; upvalues: scanRow (val); types: a1: table, a2: table, a3: string?
        local v1, v2

        if a3 ~= nil then
            local v3
            v3, v1 = scanRow(a1, a2, a3)

            if v1 ~= nil and table.find(v3, v1) ~= nil then
                return a3
            end
        end

        v1 = scanRow(a1, a2, nil)
        local direction = a2.direction
        local v4 = #v1

        if (if v4 ~= 0 then
            if direction ~= Enum.TextDirection.RightToLeft then v1[1] else v1[v4]
        else
            nil)
            == nil then
            return nil
        end

        return a1[v2].id
    end,
    nextEligibleAfter = function(a1, a2, a3)
        -- Line: 259
        -- upvalues: scanRow (val), nextIndex (val)
        -- types: a1: table, a2: string, a3: table
        local v1, v2 = scanRow(a1, a3, a2)
        local v3 = nextIndex(v1, v2, a3.direction)

        if v3 == nil then
            return nil
        end

        return a1[v3].id
    end,
}