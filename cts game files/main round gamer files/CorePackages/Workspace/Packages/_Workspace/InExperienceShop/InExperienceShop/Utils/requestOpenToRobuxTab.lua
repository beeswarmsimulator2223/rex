-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.requestOpenToRobuxTab
-- Decompile time: 1.19 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local isSideSheetEnabled = require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)

return function() -- Line: 7; upvalues: isSideSheetEnabled (val), getInExperienceShopStore (val)
    if isSideSheetEnabled then
        getInExperienceShopStore(false).setShouldOpenToRobuxTab(true)
    end
end