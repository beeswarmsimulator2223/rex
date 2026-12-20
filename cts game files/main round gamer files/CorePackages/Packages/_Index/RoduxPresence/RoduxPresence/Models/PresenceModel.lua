-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence.Models.PresenceModel
-- Decompile time: 2.06 ms

local RoduxPresence = script:FindFirstAncestor("RoduxPresence")
local Parent = RoduxPresence.Parent
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local Enums = require(RoduxPresence.Enums)
local u15 = {}

function u15.new(a1) -- Line: 10; upvalues: u15 (val)
    assert((u15.isValid(a1)))

    u15.__index = u15
    setmetatable(a1, u15)

    return a1
end

function u15.mock(a1) -- Line: 22; upvalues: u15 (val)
    local v1 = a1 or {}
    return (u15.new({
        gameId = v1.gameId or "Game-OoooOO-Id",
        invisibleModeExpiry = v1.invisibleModeExpiry or "2061-01-01T00:00:00Z",
        lastLocation = v1.lastLocation or "LastLocation",
        lastOnline = v1.lastOnline or "LastOnline-OOOoOO",
        placeId = v1.placeId or 123,
        rootPlaceId = v1.rootPlaceId or 234,
        universeId = v1.universeId or 345,
        userId = v1.userId or 456,
        userPresenceType = v1.userPresenceType or 0,
    }))
end

function u15.format(a1) -- Line: 40; upvalues: Cryo (val), Enums (val)
    return Cryo.Dictionary.join(
        a1,
        {userPresenceType = Enums.PresenceType.fromRawValue(a1.userPresenceType)}
    )
end

u15.isValid = t.interface({
    gameId = t.optional(t.string),
    invisibleModeExpiry = t.optional(t.string),
    lastLocation = t.string,
    lastOnline = t.string,
    placeId = t.optional(t.union(t.numberPositive, t.string)),
    rootPlaceId = t.optional(t.union(t.numberPositive, t.string)),
    universeId = t.optional(t.union(t.numberPositive, t.string)),
    userId = t.union(t.numberPositive, t.string),
    userPresenceType = function(a1) -- Line: 55; upvalues: Enums (val)
        return Enums.PresenceType.fromRawValue(a1) ~= nil
    end,
})

return u15