-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp
-- Decompile time: 13.81 ms

local _script = script
local RobloxSubscriptionFlowCompleteReason = require(_script.Enums.RobloxSubscriptionFlowCompleteReason)
local SurfaceName = require(_script.Enums.SurfaceName)
local SurfaceContext = require(_script.Enums.SurfaceContext)
local PurchaseClientSessionIdType = require(_script.Enums.PurchaseClientSessionIdType)
local SubscriptionGrantType = require(_script.Enums.SubscriptionGrantType)
local RobloxPlusSheetKind = require(_script.Enums.RobloxPlusSheetKind)
local CampaignStringsLoadingStatus = require(_script.Enums.CampaignStringsLoadingStatus)
local Parent = _script.Parent
local FFlagEnablePlusReferralEntrypointTelemetry = require(Parent.SharedFlags).FFlagEnablePlusReferralEntrypointTelemetry
local Entrypoint = if not FFlagEnablePlusReferralEntrypointTelemetry then
    nil
else
    require(_script.Enums.Entrypoint)
local FFlagTTOnboardingSheet = require(_script.Flags.FFlagTTOnboardingSheet)
local BlackbirdUpsellBanner = require(_script.Components.BlackbirdUpsellBanner)
local RobloxPlusUpsellBanner = require(_script.Components.RobloxPlusUpsellBanner)
local getRobloxSubscriptionProducts = require(_script.Network.getRobloxSubscriptionProducts)

require(_script.types)

local RobloxSubscriptionSignals = require(_script.Store.RobloxSubscriptionSignals)

return {
    initiateRobloxSubscriptionPurchase = require(script.Flows.initiateRobloxSubscriptionPurchase),
    resetRobloxSubscriptionPurchaseConfiguration = function() -- Line: 51
        require(script.Flows.resetRobloxSubscriptionPurchaseConfiguration)()
    end,
    openTTSheet = if not FFlagTTOnboardingSheet then nil else require(script.Flows.openTTSheet),
    startRobloxSubscriptionPurchaseFromUpsell = require(script.Flows.startRobloxSubscriptionPurchaseFromUpsell),
    SurfaceContext = SurfaceContext,
    SurfaceName = SurfaceName,
    Entrypoint = if not FFlagEnablePlusReferralEntrypointTelemetry then nil else Entrypoint,
    PurchaseClientSessionIdType = PurchaseClientSessionIdType,
    RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionFlowCompleteReason,
    SubscriptionGrantType = SubscriptionGrantType,
    RobloxPlusSheetKind = RobloxPlusSheetKind,
    CampaignStringsLoadingStatus = CampaignStringsLoadingStatus,
    Flags = {
        FFlagTTOnboardingSheet = require(_script.Flags.FFlagTTOnboardingSheet),
        FFlagClaimSheetWaitForCampaignStrings = require(_script.Flags.FFlagClaimSheetWaitForCampaignStrings),
        FFlagSubscriptionSheetCampaignLocalizations = require(Parent.SharedFlags).FFlagSubscriptionSheetCampaignLocalizations,
        FFlagRobloxPlusSheetLayoutOptions = require(_script.Flags.FFlagRobloxPlusSheetLayoutOptions),
    },
    Components = {BlackbirdUpsellBanner = BlackbirdUpsellBanner, RobloxPlusUpsellBanner = RobloxPlusUpsellBanner},
    Network = {
        getRobloxSubscriptionProducts = getRobloxSubscriptionProducts,
        claimTrial = require(_script.Network.claimTrial),
    },
    RobloxSubscriptionSignals = RobloxSubscriptionSignals,
    CampaignLocalizations = require(_script.Store.CampaignLocalizations),
    Utils = {
        getSubscriptionPurchaseCloseCallback = require(_script.Utils.getSubscriptionPurchaseCloseCallback),
    },
    ["jest.config"] = script["jest.config"],
}