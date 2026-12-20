-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isDurableItemExpired
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local FFlagAXRemoveExpiredItemsFromInventory = require(Parent.AvatarExperienceFlags).FFlagAXRemoveExpiredItemsFromInventory

return function(a1) -- Line: 11; upvalues: FFlagAXRemoveExpiredItemsFromInventory (val); types: a1: string
    if not FFlagAXRemoveExpiredItemsFromInventory then
        return false
    end

    local v1 = DateTime.fromIsoDate(a1)

    if not v1 then
        return false
    end

    return v1.UnixTimestamp <= (DateTime.now()).UnixTimestamp
end