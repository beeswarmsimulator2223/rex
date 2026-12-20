-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.Navigators.createInventoryPageRoute
-- Decompile time: 3.81 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.React)

local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
require(script.Parent.createPagesNavigator)

return function(a1, a2) -- Line: 18; upvalues: InventoryPagesData (val); types: a1: string
    local v1 = InventoryPagesData[a1]
    local v2 = ("createInventoryPageRoute: no InventoryPagesData entry for screen \"%*\""):format(a1)

    assert(v1 ~= nil, v2)

    return {[a1] = {screen = a2, params = {pageData = v1}}}
end