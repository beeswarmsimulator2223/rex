-- Script path: game:GetService("CorePackages").Packages._Index.RoduxCall.RoduxCall.Models.SuggestedCalleeModel
-- Decompile time: 1.05 ms

local RoduxCall = script:FindFirstAncestor("RoduxCall")
local Parent = RoduxCall.Parent
local t = require(Parent.t)
local Cryo = require(Parent.Cryo)
local Enums = require(RoduxCall.Enums)
local u15 = {}

function u15.new(a1) -- Line: 9; upvalues: u15 (val)
    assert((u15.isValid(a1)))

    u15.__index = u15
    setmetatable(a1, u15)

    return a1
end

function u15.mock(a1) -- Line: 21; upvalues: u15 (val)
    local v1 = a1 or {}
    return (u15.new({
        lastLocation = "",
        userId = v1.userId or 12345,
        userPresenceType = v1.userPresenceType or "Offline",
    }))
end

function u15.format(a1) -- Line: 33; upvalues: Cryo (val), Enums (val)
    return Cryo.Dictionary.join(
        a1,
        {userPresenceType = Enums.PresenceType[a1.userPresenceType]}
    )
end

u15.isValid = t.strictInterface({
    userId = t.number,
    userPresenceType = function(a1) -- Line: 41; upvalues: Enums (val)
        return Enums.PresenceType[a1] ~= nil
    end,
    lastLocation = t.string,
})

return u15