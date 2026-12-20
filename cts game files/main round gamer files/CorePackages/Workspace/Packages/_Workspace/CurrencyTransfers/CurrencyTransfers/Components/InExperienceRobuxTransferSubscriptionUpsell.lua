-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.InExperienceRobuxTransferSubscriptionUpsell
-- Decompile time: 2.19 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AmpWizardTransferConstants = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)
local InExpAmpWizardController = (require(Parent.AmpUpsell)).InExpAmpWizardController
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext

return function(a1)
    -- Line: 32
    -- upvalues: useLocalization (val), TransferLocalizationKeys (val), React (val), SurfaceName (val)
    -- upvalues: SurfaceContext (val), InExpAmpWizardController (val), AmpWizardTransferConstants (val)
    -- types: a1: table
    local v1 = useLocalization(TransferLocalizationKeys.Presets.SubscriptionUpsellContainer)
    local onClose = a1.onClose
    local u8 = v1.UpsellSubscriptionTitle or ""

    React.useEffect(
        function()
            -- Line: 43
            -- upvalues: u8 (val), SurfaceName (upval), SurfaceContext (upval), InExpAmpWizardController (upval)
            -- upvalues: onClose (val), AmpWizardTransferConstants (upval)
            local v1 = {
                purchaseUIOptions = {title = u8},
                surfaceName = SurfaceName.RobuxTransferUpsell,
                surfaceContext = SurfaceContext.InGame,
            }
            InExpAmpWizardController.OpenAmpWizardContainerInExp(
                "CanInitiateRobuxTransfer",
                function() -- Line: 57; upvalues: onClose (upval)
                    onClose()
                end,
                v1,
                AmpWizardTransferConstants.ENTRY_POINT_EVENT_CTX,
                nil,
                AmpWizardTransferConstants.NAMESPACE_NAME
            )
        end,
        {}
    )

    return React.createElement(
        React.Fragment,
        {}
    )
end