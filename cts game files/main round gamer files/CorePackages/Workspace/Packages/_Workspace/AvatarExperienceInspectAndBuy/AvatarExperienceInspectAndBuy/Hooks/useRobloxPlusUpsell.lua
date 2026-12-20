-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useRobloxPlusUpsell
-- Decompile time: 4.75 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(AvatarExperienceInspectAndBuy.Types)

local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
local FFlagEnablePlusReferralEntrypointTelemetry = (require(Parent.SharedFlags)).FFlagEnablePlusReferralEntrypointTelemetry

return function(a1)
    -- Line: 28
    -- upvalues: SignalsReact (val), RobloxSubscriptionPurchaseApp (val), useLocalization (val), React (val)
    -- upvalues: FFlagEnablePlusReferralEntrypointTelemetry (val), getPriceStatus (val), PriceStatus (val)
    -- upvalues: getAppFeaturePolicies (val)
    local u8 = SignalsReact.useSignalState(RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals.get().getHasRobloxSubscription)
    local u11 = useLocalization({getRobloxPlus = "Feature.RobloxSubscription.Title.GetBlackbird"})
    local u16 = React.useCallback(
        function()
            -- Line: 34
            -- upvalues: RobloxSubscriptionPurchaseApp (upval), FFlagEnablePlusReferralEntrypointTelemetry (upval)
            RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
                nil,
                nil,
                nil,
                RobloxSubscriptionPurchaseApp.SurfaceName.AvatarSpawnEffects,
                RobloxSubscriptionPurchaseApp.SurfaceContext.InGame,
                nil,
                if not FFlagEnablePlusReferralEntrypointTelemetry then
                    nil
                else
                    {entrypoint = RobloxSubscriptionPurchaseApp.Entrypoint.InspectAndBuy}
            )
        end,
        {}
    )

    return React.useMemo(
        function()
            -- Line: 48
            -- upvalues: a1 (val), getPriceStatus (upval), PriceStatus (upval), u8 (val), getAppFeaturePolicies (upval)
            -- upvalues: u11 (val), u16 (val)
            if a1
                and a1.isPlusExclusive
                and (getPriceStatus(a1)) ~= PriceStatus.Owned
                and not u8
                and not getAppFeaturePolicies().getDisableBlackbirdEntrypoints() then
                return {text = u11.getRobloxPlus, onActivated = u16}
            end

            return nil
        end,
        {a1, u8, u11, u16}
    )
end