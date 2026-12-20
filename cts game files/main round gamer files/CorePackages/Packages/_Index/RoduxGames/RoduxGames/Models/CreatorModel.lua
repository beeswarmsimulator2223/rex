-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Models.CreatorModel
-- Decompile time: 2.21 ms

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local Parent = RoduxGames.Parent
local t = require(Parent.t)
local CreatorType = require(RoduxGames.Enums).CreatorType
local u13 = {}

function u13.new(a1) -- Line: 15; upvalues: u13 (val)
    assert((u13.isValid(a1)))

    u13.__index = u13
    setmetatable(a1, u13)

    return a1
end

function u13.mock(a1) -- Line: 27; upvalues: u13 (val), CreatorType (val)
    local v1 = a1 or {}
    local new = u13.new
    local v2 = {
        creatorId = v1.creatorId or "creatorId",
        creatorName = v1.creatorName or "creatorName",
    }
    local creatorType = v1.creatorType or CreatorType.User
    v2.creatorType = creatorType

    return (new(v2))
end

function u13.format(a1) -- Line: 39; upvalues: u13 (val), CreatorType (val)
    return (u13.new({
        creatorId = tostring(a1.id),
        creatorName = a1.name,
        creatorType = CreatorType.fromRawValue(a1.type),
    }))
end

u13.isValid = t.strictInterface({creatorId = t.string, creatorName = t.string, creatorType = t.userdata})

return u13