-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.fetchShopWidgetsOnly
-- Decompile time: 0.94 ms

local HttpService = game:GetService("HttpService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent

require(Parent.Promise)
require(InExperienceShop.Types)

local fetchShopItemIds = require(script.Parent.fetchShopItemIds)
local buildShopDataFromWidgets = require(script.Parent.buildShopDataFromWidgets)

return function() -- Line: 30; upvalues: HttpService (val), fetchShopItemIds (val), buildShopDataFromWidgets (val)
    return (fetchShopItemIds((HttpService:GenerateGUID(false)))):andThen(function(a1)
        -- Line: 35
        -- upvalues: buildShopDataFromWidgets (upval)
        return buildShopDataFromWidgets(a1, nil)
    end)
end