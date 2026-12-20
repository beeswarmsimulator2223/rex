-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.sendPrivateServerConfigEvent
-- Decompile time: 1.80 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local default = require(Parent.LoggingProtocol).default
local VIPServerPostPurchaseTelemetry = require(PurchasePrompt.Events.VIPServerPostPurchaseTelemetry)

require(PurchasePrompt.types)

return function(a1) -- Line: 8; upvalues: default (val), VIPServerPostPurchaseTelemetry (val)
    default:logRobloxTelemetryEvent(
        VIPServerPostPurchaseTelemetry.PrivateServerConfigEvent,
        {
            default.StandardizedFields.addOsInfo,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        },
        a1
    )
end