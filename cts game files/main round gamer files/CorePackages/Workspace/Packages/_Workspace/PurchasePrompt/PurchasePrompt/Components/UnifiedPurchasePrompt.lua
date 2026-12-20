-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.UnifiedPurchasePrompt
-- Decompile time: 6.21 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local React = require(Parent.React)

require(Parent.IAPExperience)

local PurchasePromptApp = require(PurchasePrompt.Components.PurchasePromptApp)
local SetPurchaseCallbacks = require(PurchasePrompt.Actions.SetPurchaseCallbacks)
local SetPostPurchaseActions = require(PurchasePrompt.Actions.SetPostPurchaseActions)
local SetProductPayload = require(PurchasePrompt.Actions.SetProductPayload)
local SetPurchaseAnalyticsMetadata = require(PurchasePrompt.Actions.SetPurchaseAnalyticsMetadata)
local SetPurchaseOptions = require(PurchasePrompt.Actions.SetPurchaseOptions)
local dispatchPurchaseForProductPayload = require(PurchasePrompt.Utils.dispatchPurchaseForProductPayload)

require(PurchasePrompt.types)

local SharedFlags = require(Parent.SharedFlags)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = SharedFlags.FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local FFlagPurchasePromptSubtitleForTimedOptions = SharedFlags.FFlagPurchasePromptSubtitleForTimedOptions

require(PurchasePrompt.types)

return function(a1)
    -- Line: 32
    -- upvalues: React (val), SetProductPayload (val), SetPurchaseCallbacks (val), SetPostPurchaseActions (val)
    -- upvalues: SetPurchaseAnalyticsMetadata (val), FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val)
    -- upvalues: SetPurchaseOptions (val), dispatchPurchaseForProductPayload (val), PurchasePromptApp (val)
    -- upvalues: FFlagPurchasePromptSubtitleForTimedOptions (val)
    -- types: a1: table
    local store = a1.store
    local useEffect = React.useEffect
    local v1 = {a1.productPayload, a1.purchaseCallbacks, a1.postPurchaseActions}

    useEffect(
        function()
            -- Line: 34
            -- upvalues: a1 (val), store (val), SetProductPayload (upval), SetPurchaseCallbacks (upval)
            -- upvalues: SetPostPurchaseActions (upval), SetPurchaseAnalyticsMetadata (upval)
            -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (upval), SetPurchaseOptions (upval)
            -- upvalues: dispatchPurchaseForProductPayload (upval)
            local productPayload = a1.productPayload
            store:dispatch((SetProductPayload(productPayload)))

            if a1.purchaseCallbacks then
                store:dispatch((SetPurchaseCallbacks(a1.purchaseCallbacks)))
            end

            if a1.postPurchaseActions then
                store:dispatch((SetPostPurchaseActions(a1.postPurchaseActions)))
            end

            if a1.purchaseAnalyticsMetadata then
                store:dispatch(
                    (SetPurchaseAnalyticsMetadata({
                        surface = a1.purchaseAnalyticsMetadata.surface,
                        productUniverseId = a1.purchaseAnalyticsMetadata.productUniverseId,
                    }))
                )
            end

            if FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow and a1.purchaseOptions then
                store:dispatch((SetPurchaseOptions(a1.purchaseOptions)))
            end

            dispatchPurchaseForProductPayload(
                function(a1) -- Line: 58; upvalues: store (upval)
                    store:dispatch(a1)
                end,
                productPayload,
                nil,
                false
            )
        end,
        v1
    )

    return React.createElement(
        PurchasePromptApp,
        {
            store = store,
            network = a1.network,
            subtitleView = if not FFlagPurchasePromptSubtitleForTimedOptions then nil else a1.subtitleView,
        }
    )
end