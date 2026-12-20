-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Models.GameMediaModel
-- Decompile time: 1.76 ms

local Parent = (script:FindFirstAncestor("RoduxGames")).Parent
local t = require(Parent.t)
local u9 = {}

function u9.new(a1) -- Line: 19; upvalues: u9 (val); types: a1: table
    assert((u9.isValid(a1)))

    u9.__index = u9
    setmetatable(a1, u9)

    return a1
end

function u9.mock(a1) -- Line: 31; upvalues: u9 (val)
    local v1 = a1 or {}
    return (u9.new({
        assetTypeId = v1.assetTypeId or 1,
        assetType = v1.assetType or "Image",
        imageId = v1.imageId or 1234567890,
        approved = v1.approved or false,
    }))
end

function u9.format(a1) -- Line: 44; upvalues: u9 (val); types: a1: table
    return (u9.new({
        assetTypeId = a1.assetTypeId,
        assetType = a1.assetType,
        imageId = a1.imageId,
        videoHash = a1.videoHash,
        videoTitle = a1.videoTitle,
        approved = if not a1.approved then false else a1.approved,
        altText = a1.altText,
    }))
end

u9.isValid = t.strictInterface({
    assetTypeId = t.optional(t.number),
    assetType = t.string,
    imageId = t.optional(t.number),
    videoHash = t.optional(t.string),
    videoTitle = t.optional(t.string),
    approved = t.boolean,
    altText = t.optional(t.string),
})

return u9