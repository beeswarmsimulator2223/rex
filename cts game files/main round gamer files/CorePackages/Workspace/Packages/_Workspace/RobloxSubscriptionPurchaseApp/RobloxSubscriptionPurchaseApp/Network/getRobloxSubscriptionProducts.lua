-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProducts
-- Decompile time: 2.03 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Promise = require(Parent.Promise)
local GetRobloxSubscriptionProductsModel = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

require(Parent.LuauPolyfill)

local Constants = require(RobloxSubscriptionPurchaseApp.Constants)
local MarketplaceService = game:GetService("MarketplaceService")

return function()
    -- Line: 15
    -- upvalues: Promise (val), MarketplaceService (val), Constants (val), GetRobloxSubscriptionProductsModel (val)
    return Promise.new(function(a1, a2)
        -- Line: 16
        -- upvalues: MarketplaceService (upval), Constants (upval), GetRobloxSubscriptionProductsModel (upval)
        local success, err = pcall(function() -- Line: 17; upvalues: MarketplaceService (upval), Constants (upval)
            return MarketplaceService:GetAvailableSubscriptionProductsAsync(Constants.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE)
        end)

        if not success then
            a2((tostring(err)))
            return
        end

        local v1 = err or {}
        a1((GetRobloxSubscriptionProductsModel.format(v1)))
    end)
end