-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.sendUnifiedPurchaseEventLog
-- Decompile time: 1.46 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local default = require(Parent.LoggingProtocol).default
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)

function sendUnifiedPurchaseEventLog(a1) -- Line: 7; upvalues: default (val), UnifiedPurchaseTelemetry (val)
    default:logRobloxTelemetryEvent(
        UnifiedPurchaseTelemetry.UnifiedProductPurchaseFlowEvent,
        {
            Enum.TelemetryStandardizedField.AddOsInfo,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        },
        a1
    )
end

return sendUnifiedPurchaseEventLog