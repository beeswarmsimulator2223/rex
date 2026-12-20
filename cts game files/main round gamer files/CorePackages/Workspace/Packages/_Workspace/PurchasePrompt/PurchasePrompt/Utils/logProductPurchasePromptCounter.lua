-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.logProductPurchasePromptCounter
-- Decompile time: 2.56 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ProductPurchasePromptCounter = require(Parent.IAPExperience).Counters.ProductPurchasePromptCounter.ProductPurchasePromptCounter
local default = require(Parent.LoggingProtocol).default
local PromptState = require(PurchasePrompt.Enums.PromptState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local FFlagFixPurchasingErrorCounter = require(PurchasePrompt.Flags.FFlagFixPurchasingErrorCounter)
local FFlagAddSurfaceAndProductTypeToPromptCounter = require(PurchasePrompt.Flags.FFlagAddSurfaceAndProductTypeToPromptCounter)

return function(a1, a2, a3, a4)
    -- Line: 12
    -- upvalues: FFlagFixPurchasingErrorCounter (val), default (val), ProductPurchasePromptCounter (val)
    -- upvalues: PurchaseError (val), FFlagAddSurfaceAndProductTypeToPromptCounter (val), PromptState (val)
    -- types: a3: string?, a4: string?
    if not FFlagFixPurchasingErrorCounter then
        default:logRobloxTelemetryCounter(
            ProductPurchasePromptCounter,
            1,
            {
                promptState = tostring(a1),
                purchaseError = if a1 ~= PromptState.Error then "" else tostring(a2),
                surface = if not FFlagAddSurfaceAndProductTypeToPromptCounter then nil else a3 or "Unknown",
                productType = if not FFlagAddSurfaceAndProductTypeToPromptCounter then nil else a4 or "Unknown",
            }
        )
        return
    end

    local v1 = {promptState = tostring(a1)}
    local v2 = if not PurchaseError.isMember(a2) then
        tostring(PurchaseError.UnknownFailure)
    else
        tostring(a2)
    v1.purchaseError = v2
    v1.surface = if not FFlagAddSurfaceAndProductTypeToPromptCounter then nil else a3 or "Unknown"
    v1.productType = if not FFlagAddSurfaceAndProductTypeToPromptCounter then nil else a4 or "Unknown"

    default:logRobloxTelemetryCounter(ProductPurchasePromptCounter, 1, v1)
end