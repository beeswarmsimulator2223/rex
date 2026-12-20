-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent
-- Decompile time: 1.57 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local buildSubscriptionPurchaseFlowPayload = require(RobloxSubscriptionPurchaseApp.Utils.buildSubscriptionPurchaseFlowPayload)
local sendSubscriptionPurchaseFlowEvent = require(RobloxSubscriptionPurchaseApp.Utils.sendSubscriptionPurchaseFlowEvent)

return function(a1, a2)
    -- Line: 11
    -- upvalues: buildSubscriptionPurchaseFlowPayload (val), sendSubscriptionPurchaseFlowEvent (val)
    -- types: a1: string, a2: table?
    local v1 = buildSubscriptionPurchaseFlowPayload(a1)

    if a2 then
        for k, v in pairs(a2) do
            v1[k] = v
        end
    end

    sendSubscriptionPurchaseFlowEvent(v1)
end