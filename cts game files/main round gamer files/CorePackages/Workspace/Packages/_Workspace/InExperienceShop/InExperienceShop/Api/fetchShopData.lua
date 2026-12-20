-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.fetchShopData
-- Decompile time: 0.46 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent

require(Parent.Promise)

local MockShopData = require(InExperienceShop.Mocks.MockShopData)
require(InExperienceShop.Types)

return function() -- Line: 12; upvalues: MockShopData (val)
    return MockShopData.getShopData()
end