-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Getters.getInventoryPageStore
-- Decompile time: 0.88 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local createInventoryPageStore = require(AvatarWorkshop.Stores.Creators.createInventoryPageStore)

require(AvatarWorkshop.Constants.InventoryPagesData)

local u14 = {}

return function(a1) -- Line: 14; upvalues: u14 (val), createInventoryPageStore (val)
    if u14[a1] then
        return u14[a1]
    end

    u14[a1] = (createInventoryPageStore(a1))

    return u14[a1]
end