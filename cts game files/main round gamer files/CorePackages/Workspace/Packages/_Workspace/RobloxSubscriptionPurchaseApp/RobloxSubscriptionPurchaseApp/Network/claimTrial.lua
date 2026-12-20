-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.claimTrial
-- Decompile time: 2.17 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Promise = require(Parent.Promise)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Constants = require(RobloxSubscriptionPurchaseApp.Constants)
local HttpRequest = require(script.Parent.HttpRequest)

require(RobloxSubscriptionPurchaseApp.Enums.SubscriptionGrantType)

local ROBLOX_SUBSCRIPTION_PRODUCT_TYPE = Constants.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE
local u37 = UrlBuilder.new({
    path = "subscriptions/v2/products",
    base = UrlBase.APIS,
    query = {
        {name = "productType", optional = false, value = ROBLOX_SUBSCRIPTION_PRODUCT_TYPE},
        {name = "includePurchased", value = "false", optional = false},
        {name = "grantType", value = "{grantType}", optional = false},
    },
})
local u47 = UrlBuilder.new({
    base = UrlBase.APIS,
    path = "subscriptions/v2/products/" .. ROBLOX_SUBSCRIPTION_PRODUCT_TYPE .. "/{productId}/claim",
    query = {{name = "grantType", value = "{grantType}", optional = false}},
})

return function(a1) -- Line: 40; upvalues: HttpRequest (val), u37 (val), Promise (val), u47 (val)
    local u3 = HttpRequest.new()
    return (u3:get(
        (u37({grantType = a1}))
    )):andThen(function(a1_2) -- Line: 45; upvalues: Promise (upval), u47 (upval), a1 (val), u3 (val)
        local products = a1_2 and a1_2.products and a1_2.products[1]
        local productKey = products and products.productKey and products.productKey.id

        if productKey and productKey ~= "" then
            return u3:post(
                u47({productId = productKey, grantType = a1}),
                {}
            )
        end

        return Promise.reject("No eligible trial product found")
    end)
end