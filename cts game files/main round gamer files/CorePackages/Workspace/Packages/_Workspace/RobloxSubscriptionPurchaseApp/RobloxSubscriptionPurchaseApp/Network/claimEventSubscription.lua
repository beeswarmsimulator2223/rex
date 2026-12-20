-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.claimEventSubscription
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local HttpRequest = require(script.Parent.HttpRequest)
local u24 = game:DefineFastString("AXGetEventEligibilityEventName", "TurkeyTrot")
local u30 = game:DefineFastString("AXGetEventEligibilityProductId", "3401490850583284716")
local u36 = game:DefineFastString("AXGetEventEligibilityProductType", "RobloxPlus")
local u40 = UrlBuilder_3.new({path = "subscriptions/v2/events/claim", base = UrlBase.APIS})

return function() -- Line: 19; upvalues: HttpRequest (val), u40 (val), u24 (val), u30 (val), u36 (val)
    return (HttpRequest.new()):post(
        u40(),
        {eventType = u24, subscriptionProductKey = {id = u30, type = u36}}
    )
end