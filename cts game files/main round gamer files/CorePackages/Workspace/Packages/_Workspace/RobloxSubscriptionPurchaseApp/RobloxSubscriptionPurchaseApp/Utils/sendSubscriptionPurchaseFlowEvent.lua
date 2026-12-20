-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.sendSubscriptionPurchaseFlowEvent
-- Decompile time: 2.19 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local default = require(Parent.LoggingProtocol).default
local SubscriptionPurchaseFlowTelemetry = require(RobloxSubscriptionPurchaseApp.Events.SubscriptionPurchaseFlowTelemetry)

function sendSubscriptionPurchaseFlowEvent(a1)
    -- Line: 7
    -- upvalues: default (val), SubscriptionPurchaseFlowTelemetry (val)
    -- types: a1: table
    default:logRobloxTelemetryEvent(
        SubscriptionPurchaseFlowTelemetry.SubscriptionPurchaseFlowEvent,
        {
            default.StandardizedFields.addOsInfo,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        },
        a1
    )
end

return sendSubscriptionPurchaseFlowEvent