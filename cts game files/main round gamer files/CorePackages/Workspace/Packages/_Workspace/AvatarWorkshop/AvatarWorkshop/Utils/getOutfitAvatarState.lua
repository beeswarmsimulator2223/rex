-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.getOutfitAvatarState
-- Decompile time: 1.17 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.DataHydration.AvatarInventory)
require(AvatarWorkshop.Stores.AvatarStateTypes)

local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local u18 = {}

return function(a1, a2) -- Line: 17; upvalues: u18 (val), createAvatarStateFromOutfitDetail (val); types: a1: string
    local v1 = u18[a1]

    if v1 and v1.outfitDetail == a2 then
        return v1.avatarState
    end

    local v2 = table.freeze(createAvatarStateFromOutfitDetail(a2))
    u18[a1] = {outfitDetail = a2, avatarState = v2}

    return v2
end