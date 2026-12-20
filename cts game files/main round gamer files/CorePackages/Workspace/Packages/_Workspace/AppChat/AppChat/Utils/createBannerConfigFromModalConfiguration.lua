-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.createBannerConfigFromModalConfiguration
-- Decompile time: 5.12 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local SocialCommon = require(Parent.SocialCommon)
local SocialUpsell = require(Parent.SocialUpsell)
local AppChatNetworking = require(Parent.AppChatNetworking)
local SocialUpsellType = require(Parent.SocialUpsell).Enums.SocialUpsellType
local getDeepValue = SocialCommon.Utils.getDeepValue
local createCommonSocialUpsellBannerConfig = SocialUpsell.Utils.createCommonSocialUpsellBannerConfig
local Constants = SocialUpsell.Constants
local ChatLandingModalVariant = AppChatNetworking.Constants.ChatLandingModalVariant
local ConversationBottomModal = AppChatNetworking.Constants.ConversationBottomModal
local u32 = {}
u32[ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal] = SocialUpsellType.FacialAgeEstimation
u32[ChatLandingModalVariant.ChatLandingAgeVerifiedCommsUpsellModal] = SocialUpsellType.FacialAgeEstimation
u32[ConversationBottomModal.ConversationBottomAgeVerificationRequiredModal] = SocialUpsellType.ConversationFacialAgeEstimation
u32[ConversationBottomModal.NudgeToBottomChatUpsell] = SocialUpsellType.ConversationFacialAgeEstimation
local u41 = {
    open_fae_upsell = Constants.UPSELL_BUTTON_ACTION.Primary,
    open_fae_view_details = Constants.UPSELL_BUTTON_ACTION.Secondary,
    dismiss = Constants.UPSELL_BUTTON_ACTION.Dismiss,
}

local function getCountdownLabelItem(a1)
    -- Line: 44
    -- upvalues: getDeepValue (val), Cryo (val), AppChatNetworking (val), Constants (val)
    local v1 = nil
    local v2 = getDeepValue(a1, "modal_layout.header.additional_content")

    if v2 then
        local v3 = Cryo.List.findWhere(
            v2,
            function(a1) -- Line: 48; upvalues: AppChatNetworking (upval)
                return a1.type == AppChatNetworking.Constants.ModalContentType.Countdown
            end
        )

        if v3 and v2[v3].text then
            v1 = {type = Constants.UPSELL_LABEL_ITEM_TYPE_COUNTDOWN, text = v2[v3].text}
        end
    end

    return v1
end

local function getButtonAction(a1) -- Line: 62; upvalues: u41 (val)
    if a1.action and a1.action.type then
        return u41[a1.action.type]
    end

    return nil
end

return function(a1)
    -- Line: 69
    -- upvalues: u32 (val), SocialUpsellType (val), getDeepValue (val), getCountdownLabelItem (val), Cryo (val)
    -- upvalues: u41 (val), createCommonSocialUpsellBannerConfig (val)
    local Unknown = u32[a1.modal_variant] or SocialUpsellType.Unknown
    local v1 = {}
    local v2 = getDeepValue(a1, "modal_layout.buttons")
    local v3 = getCountdownLabelItem(a1)

    if v3 then
        table.insert(v1, v3)
    end

    return createCommonSocialUpsellBannerConfig({
        type = Unknown,
        title = getDeepValue(a1, "modal_layout.header.text"),
        body = getDeepValue(a1, "modal_layout.body.text"),
        isDismissable = getDeepValue(a1, "modal_layout.dismissible"),
        labelItems = v1,
        buttons = Cryo.List.filterMap(
            v2,
            function(a1) -- Line: 79; upvalues: u41 (upval)
                local v1 = if not a1.action then
                    nil
                else
                    if not a1.action.type then nil else u41[a1.action.type]

                if v1 and a1.text then
                    return {text = a1.text, action = v1}
                end

                return nil
            end
        ),
    })
end