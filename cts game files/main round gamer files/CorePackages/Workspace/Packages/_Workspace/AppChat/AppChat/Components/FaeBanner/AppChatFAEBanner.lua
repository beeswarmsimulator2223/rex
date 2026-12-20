-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.FaeBanner.AppChatFAEBanner
-- Decompile time: 5.84 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local createBannerConfigFromModalConfiguration = require(AppChat.Utils.createBannerConfigFromModalConfiguration)
local fetchChatMetadata = require(AppChat.Conversations.Thunks.fetchChatMetadata)
local React = require(Parent.React)

require(AppChat.types)

local u41 = (require(AppChat.Logger)):new(script.Name)
local useCallback = React.useCallback
local SocialUpsell = require(Parent.SocialUpsell)
local Foundation = require(Parent.Foundation)
local UpsellBanner = SocialUpsell.UpsellBanner
local startFacialAgeEstimation = SocialUpsell.Thunks.startFacialAgeEstimation
local useSocialUpsellOverlayController = SocialUpsell.Hooks.useSocialUpsellOverlayController
local UpsellComponent = SocialUpsell.Analytics.Enum.UpsellComponent
local UpsellEntrySurfaceType = SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType
local ChatLandingModalVariant = AppChatNetworking.Constants.ChatLandingModalVariant
local ConversationBottomModal = AppChatNetworking.Constants.ConversationBottomModal
local u64 = {}
u64[ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal] = UpsellEntrySurfaceType.PartyTab
u64[ChatLandingModalVariant.ChatLandingAgeVerifiedCommsUpsellModal] = UpsellEntrySurfaceType.PartyTab
u64[ConversationBottomModal.ConversationBottomAgeVerificationRequiredModal] = UpsellEntrySurfaceType.PartyChatConversationUA
u64[ConversationBottomModal.NudgeToBottomChatUpsell] = UpsellEntrySurfaceType.PartyChatConversationUA
local u73 = {}
u73[ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal] = UpsellEntrySurfaceType.PartyTabInExperience
u73[ChatLandingModalVariant.ChatLandingAgeVerifiedCommsUpsellModal] = UpsellEntrySurfaceType.PartyTabInExperience
u73[ConversationBottomModal.ConversationBottomAgeVerificationRequiredModal] = UpsellEntrySurfaceType.PartyChatConversationInExperience
u73[ConversationBottomModal.NudgeToBottomChatUpsell] = UpsellEntrySurfaceType.PartyChatConversationInExperience
local u82 = {
    [ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal] = true,
    [ChatLandingModalVariant.ChatLandingAgeVerifiedCommsUpsellModal] = true,
    [ConversationBottomModal.ConversationBottomAgeVerificationRequiredModal] = false,
    [ConversationBottomModal.NudgeToBottomChatUpsell] = false,
}
local u91 = {
    [ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal] = "padding-x-medium padding-top-xxsmall padding-bottom-large align-x-center auto-y size-full-0",
    [ChatLandingModalVariant.ChatLandingAgeVerifiedCommsUpsellModal] = "padding-x-medium padding-top-xxsmall padding-bottom-large align-x-center auto-y size-full-0",
    [ConversationBottomModal.ConversationBottomAgeVerificationRequiredModal] = "padding-large align-x-center auto-y size-full-0 stroke-standard stroke-default bg-shift-100",
    [ConversationBottomModal.NudgeToBottomChatUpsell] = "padding-large align-x-center auto-y size-full-0 stroke-standard stroke-default bg-shift-100",
}

return React.memo(function(a1)
    -- Line: 71
    -- upvalues: useDispatch (val), useIsInExperience (val), useCallback (val), fetchChatMetadata (val), u73 (val)
    -- upvalues: u64 (val), useSocialUpsellOverlayController (val), React (val), startFacialAgeEstimation (val)
    -- upvalues: SocialUpsell (val), UpsellComponent (val), createBannerConfigFromModalConfiguration (val), u41 (val)
    -- upvalues: u82 (val), u91 (val), Foundation (val), UpsellBanner (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = useIsInExperience()
    local v1 = {u2, fetchChatMetadata}
    local u10 = useCallback(
        function() -- Line: 74; upvalues: u2 (val), fetchChatMetadata (upval)
            u2(fetchChatMetadata())
        end,
        v1
    )
    local modalConfiguration = a1.modalConfiguration
    local u17 = if not u4 then
        u64[modalConfiguration.modal_variant]
    else
        u73[modalConfiguration.modal_variant]
    local u21 = useSocialUpsellOverlayController(u4)
    local v2 = {u2, u17, u4}
    local v3 = React.useCallback(
        function(a1)
            -- Line: 84
            -- upvalues: u2 (val), startFacialAgeEstimation (upval), SocialUpsell (upval), u17 (val), u10 (val)
            -- upvalues: u4 (val)
            -- types: a1: string
            u2(startFacialAgeEstimation(SocialUpsell.Enums.SocialUpsellType.FacialAgeEstimation .. u17, u10, nil, u17, u4))
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v4 = {u21.openSocialOverlay, u17}
    local v5 = useCallback_3(
        function(a1)
            -- Line: 95
            -- upvalues: u21 (val), SocialUpsell (upval), u17 (val), UpsellComponent (upval)
            -- types: a1: string
            u21.openSocialOverlay(
                SocialUpsell.Enums.SocialUpsellType.FacialAgeEstimation,
                {
                    upsellEntrySurface = u17,
                    upsellEntryComponent = UpsellComponent.Banner,
                    impressionId = a1,
                }
            )
        end,
        v4
    )
    local u43 = createBannerConfigFromModalConfiguration(modalConfiguration)

    return React.createElement(
        Foundation.View,
        {tag = u91[modalConfiguration.modal_variant]},
        {
            UpsellBanner = React.createElement(
                UpsellBanner,
                {
                    config = u43,
                    isContained = u82[modalConfiguration.modal_variant],
                    onPrimaryAction = v3,
                    onSecondaryAction = v5,
                    onDismiss = a1.onDismiss
                        or (React.useCallback(
                            function(a1) -- Line: 105; upvalues: u43 (val), u41 (upval); types: a1: string
                                if not u43.isDismissable then
                                    u41:warning("attempt to call AppChatFAEBanner onDismiss not provided and banner is not dismissable")
                                end
                            end,
                            {}
                        )),
                    upsellEntrySurface = u17,
                    upsellEntryComponent = UpsellComponent.Banner,
                    conversationId = a1.conversationId,
                }
            ),
        }
    )
end)