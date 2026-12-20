-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter
-- Decompile time: 1.61 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local ProductPurchaseSurface = require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface
local AppContext = require(PurchasePrompt.Utils.AppContext)
local types = require(PurchasePrompt.types)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: LoggingProtocol (val), AppContext (val), ProductPurchaseSurface (val), types (val)
    LoggingProtocol.default:logRobloxTelemetryCounter(
        a1,
        1,
        {
            appContext = AppContext.get(),
            surface = a2 or ProductPurchaseSurface.Unknown,
            productType = a3 or types.ProductTypeEnum.Unknown,
        }
    )
end