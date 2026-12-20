-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.handlePriceChangedError
-- Decompile time: 10.26 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local MarketplaceService = game:GetService("MarketplaceService")
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local clearProductInfoCaches = require(PurchasePrompt.Utils.clearProductInfoCaches)
local shouldCheckSubscriptionMembershipForProductType = require(PurchasePrompt.Utils.shouldCheckSubscriptionMembershipForProductType)
local FFlagEnablePriceChangedErrorHandling = require(PurchasePrompt.Flags.FFlagEnablePriceChangedErrorHandling)
local u35 = game:DefineFastFlag("ClearProductInfoCachesOnPriceChanged", false)
local u41 = game:DefineFastFlag("EnableConvertPriceChangedToUnknownFailure", false)
local EngineFeature = game:GetEngineFeature("EnableSignalCheckPlayerHasRobloxSubscription")

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: FFlagEnablePriceChangedErrorHandling (val), PurchaseError (val), u35 (val)
    -- upvalues: clearProductInfoCaches (val), EngineFeature (val)
    -- upvalues: shouldCheckSubscriptionMembershipForProductType (val), MarketplaceService (val), u41 (val)
    -- upvalues: ErrorOccurred (val)
    -- types: a3: string?
    if not FFlagEnablePriceChangedErrorHandling or a2 ~= PurchaseError.PriceChanged then
        return false
    end

    if u35 then
        clearProductInfoCaches()
    end

    if EngineFeature and shouldCheckSubscriptionMembershipForProductType(a3) then
        MarketplaceService:signalCheckPlayerHasRobloxSubscription()
    end

    a1:dispatch((ErrorOccurred(if not u41 then PurchaseError.PriceChanged else PurchaseError.UnknownFailure)))

    return true
end