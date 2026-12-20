-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProductsDirect
-- Decompile time: 1.69 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Url = require(Parent.Http).Url
local GetRobloxSubscriptionProductsModel = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local Constants = require(RobloxSubscriptionPurchaseApp.Constants)
local HttpRequest = require(script.Parent.HttpRequest)
local u24 = Url.APIS_URL .. "subscriptions/v2/products?"

return function(a1, a2)
    -- Line: 16
    -- upvalues: u24 (val), Url (val), Constants (val), HttpRequest (val), GetRobloxSubscriptionProductsModel (val)
    -- types: a1: number?, a2: boolean?
    local v1 = u24
        .. Url:makeQueryString({
            includePurchased = "false",
            productType = Constants.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE,
            referrerId = tostring(a1 or 0),
            includeUpgrades = if a2 == nil then nil else tostring(a2),
        })
    return (HttpRequest.new():get(v1)):andThen(function(a1)
        -- Line: 25
        -- upvalues: GetRobloxSubscriptionProductsModel (upval)
        return (GetRobloxSubscriptionProductsModel.formatFromRest(
            a1 or {}
        ))
    end)
end