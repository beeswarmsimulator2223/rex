-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.PlusReferralAssetCard.usePlusReferralAssetCardViewModel
-- Decompile time: 6.96 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AssetCardTypes = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes)

require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

local loadFoundationCloudAsset = require(AppChat.Utils.loadFoundationCloudAsset)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local FIntPlusReferralRewardRobux = require(Parent.SharedFlags).FIntPlusReferralRewardRobux
local FFlagEnablePlusReferralEntrypointTelemetry = require(Parent.SharedFlags).FFlagEnablePlusReferralEntrypointTelemetry
local FFlagAppChatPlusReferralHideSenderJoin = require(AppChat.Flags.FFlagAppChatPlusReferralHideSenderJoin)
local FFlagAppChatPlusReferralLargerPictogram = require(AppChat.Flags.FFlagAppChatPlusReferralLargerPictogram)

return function(a1)
    -- Line: 30
    -- upvalues: React (val), loadFoundationCloudAsset (val), useLocalization (val), FIntPlusReferralRewardRobux (val)
    -- upvalues: useIsInExperience (val), FFlagAppChatPlusReferralHideSenderJoin (val), useLocalUserId (val)
    -- upvalues: Parent (val), FFlagEnablePlusReferralEntrypointTelemetry (val), AssetCardTypes (val)
    -- upvalues: FFlagAppChatPlusReferralLargerPictogram (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 31; upvalues: loadFoundationCloudAsset (upval)
            return Content.fromUri((loadFoundationCloudAsset("pictograms/plus_robux")))
        end,
        {}
    )
    local u13 = useLocalization({
        join = "Feature.Chat.Drawer.Join",
        title = {
            "Feature.RobloxSubscription.Heading.ReferralRecipientEntry",
            amount = tostring(FIntPlusReferralRewardRobux),
        },
    })
    local u15 = useIsInExperience()
    local v1 = if not FFlagAppChatPlusReferralHideSenderJoin then nil else useLocalUserId()
    local u28 = FFlagAppChatPlusReferralHideSenderJoin

    if u28 then
        u28 = (tostring(v1)) == a1.referrerId
    end

    local referrerId = a1.referrerId
    local v2 = {referrerId, u15}
    local u39 = React.useCallback(
        function()
            -- Line: 48
            -- upvalues: Parent (upval), u15 (val), FFlagEnablePlusReferralEntrypointTelemetry (upval), referrerId (val)
            local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
            RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
                nil,
                nil,
                nil,
                RobloxSubscriptionPurchaseApp.SurfaceName.PlusReferralLandingSheet,
                if not u15 then RobloxSubscriptionPurchaseApp.SurfaceContext.InApp else RobloxSubscriptionPurchaseApp.SurfaceContext.InGame,
                nil,
                if not FFlagEnablePlusReferralEntrypointTelemetry then
                    nil
                else
                    {entrypoint = RobloxSubscriptionPurchaseApp.Entrypoint.AppChat},
                (tonumber(referrerId))
            )
        end,
        v2
    )
    local u42 = if not u28 then u39 else nil

    return React.useMemo(
        function()
            -- Line: 70
            -- upvalues: AssetCardTypes (upval), a1 (val), u5 (val), FFlagAppChatPlusReferralLargerPictogram (upval)
            -- upvalues: u42 (val), u28 (val), u13 (val), u39 (val)
            return {
                status = AssetCardTypes.Status.Ready,
                groupShape = a1.groupShape,
                mediaRef = a1.mediaRef,
                media = {
                    aspectRatio = 1,
                    isPictogram = true,
                    image = u5,
                    pictogramScale = if not FFlagAppChatPlusReferralLargerPictogram then nil else 1,
                    onActivated = u42,
                    isSelectable = not u28,
                },
                footer = {
                    titleMaxLines = 2,
                    titleText = u13.title,
                    onActivated = u42,
                    action = if not u28 then {isSelectable = false, label = u13.join, onActivated = u39} else nil,
                },
            }
        end,
        {
            a1.groupShape,
            a1.mediaRef,
            u5,
            u13.title,
            u13.join,
            u39,
            u28,
            u42,
        }
    )
end