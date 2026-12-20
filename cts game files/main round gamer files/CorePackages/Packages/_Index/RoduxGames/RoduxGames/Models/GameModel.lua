-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Models.GameModel
-- Decompile time: 1.24 ms

local Parent = (script:FindFirstAncestor("RoduxGames")).Parent
local t = require(Parent.t)
local CreatorModel = require(script.Parent.CreatorModel)
local u14 = {}

function u14.new(a1) -- Line: 18; upvalues: u14 (val)
    assert((u14.isValid(a1)))

    u14.__index = u14
    setmetatable(a1, u14)

    return a1
end

function u14.mock(a1) -- Line: 30; upvalues: u14 (val), CreatorModel (val)
    local v1 = a1 or {}
    return (u14.new({
        experienceId = v1.experienceId or "experienceId",
        name = v1.name or "name",
        description = v1.description or "description",
        price = v1.price or 666,
        rootPlaceId = v1.rootPlaceId or "rootPlaceId",
        creator = CreatorModel.mock(v1.creator),
        maxPlayers = v1.maxPlayers or 6,
        playing = v1.playing or 1000,
    }))
end

function u14.format(a1) -- Line: 47; upvalues: u14 (val), CreatorModel (val)
    return (u14.new({
        experienceId = tostring(a1.id),
        name = a1.name,
        description = a1.description or "",
        price = a1.price or 0,
        rootPlaceId = tostring(a1.rootPlaceId),
        creator = CreatorModel.format(a1.creator),
        maxPlayers = a1.maxPlayers,
        playing = a1.playing,
    }))
end

u14.isValid = t.strictInterface({
    experienceId = t.string,
    name = t.string,
    description = t.string,
    price = t.number,
    rootPlaceId = t.string,
    creator = CreatorModel.isValid,
    maxPlayers = t.number,
    playing = t.number,
})

return u14