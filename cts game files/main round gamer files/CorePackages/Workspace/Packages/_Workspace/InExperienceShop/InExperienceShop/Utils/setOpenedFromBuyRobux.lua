-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.setOpenedFromBuyRobux
-- Decompile time: 0.69 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)

return function(a1) -- Line: 5; upvalues: getInExperienceShopStore (val); types: a1: boolean
    getInExperienceShopStore(false).setOpenedFromBuyRobux(a1)
end