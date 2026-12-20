-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Utils.createBannerConfigFromUpsellCardVariation
-- Decompile time: 5.68 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local getDeepValue = require(Parent.SocialCommon).Utils.getDeepValue
local createCommonSocialUpsellBannerConfig = require(script.Parent.createCommonSocialUpsellBannerConfig)

require(SocialUpsell.Types)

local Constants = require(SocialUpsell.Constants)
local SocialUpsellType = require(SocialUpsell.Enum.SocialUpsellType)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAgeBasedUXHomepageVerificationBannerLockIcon = SharedFlags.FFlagAgeBasedUXHomepageVerificationBannerLockIcon
local FFlagAgeBasedUXHomepageVerificationBannerGreyButton = SharedFlags.FFlagAgeBasedUXHomepageVerificationBannerGreyButton
local u31 = {
    OpenFaeUpsell = Constants.UPSELL_BUTTON_ACTION.Primary,
    OpenFaeViewDetails = Constants.UPSELL_BUTTON_ACTION.Secondary,
    Dismiss = Constants.UPSELL_BUTTON_ACTION.Dismiss,
}
local u38 = {Fae = SocialUpsellType.FacialAgeEstimation}

local function getButtonAction(a1) -- Line: 69; upvalues: u31 (val); types: a1: table
    if a1.action and a1.action.type then
        return u31[a1.action.type]
    end

    return nil
end

return function(a1, a2)
    -- Line: 76
    -- upvalues: u38 (val), SocialUpsellType (val), Constants (val), u31 (val)
    -- upvalues: FFlagAgeBasedUXHomepageVerificationBannerGreyButton (val), createCommonSocialUpsellBannerConfig (val)
    -- upvalues: getDeepValue (val), FFlagAgeBasedUXHomepageVerificationBannerLockIcon (val)
    -- types: a1: table, a2: table?
    local v1, v2
    local Unknown = u38[a1.upsellCardType] or SocialUpsellType.Unknown
    local upsellCardV2Config = a1.upsellCardV2Config
    local v3 = {}
    local v4 = {}

    if upsellCardV2Config.label_items then
        for i, j in upsellCardV2Config.label_items do
            if j.type == "Countdown" and j.metadata and j.metadata.countdown_text then
                table.insert(
                    v3,
                    {
                        type = Constants.UPSELL_LABEL_ITEM_TYPE_COUNTDOWN,
                        text = j.metadata.countdown_text,
                    }
                )
            end
        end
    end

    if not upsellCardV2Config.buttons then
        v1 = a2
    else
        local v5, v6
        v2 = nil
        local v7 = nil
        v1 = a2

        for k, n in upsellCardV2Config.buttons, v2, v7 do
            v5 = if not n.action then
                nil
            else
                if not n.action.type then nil else u31[n.action.type]

            if v5 then
                v6 = {text = n.text, action = v5}
                v6.variantOverride = if not FFlagAgeBasedUXHomepageVerificationBannerGreyButton then
                    nil
                else
                    if not v1 then
                        nil
                    else
                        if v5 ~= Constants.UPSELL_BUTTON_ACTION.Primary then
                            nil
                        else
                            v1.primaryButtonVariantOverride

                table.insert(v4, v6)
            end
        end
    end

    v2 = {}
    v2.type = Unknown
    v2.title = getDeepValue(upsellCardV2Config, "header.text")
    v2.body = getDeepValue(upsellCardV2Config, "body.text")
    v2.image = getDeepValue(upsellCardV2Config, "image")
    v2.isDismissable = getDeepValue(upsellCardV2Config, "dismissable")
    v2.labelItems = v3
    v2.buttons = v4
    v2.icon = if not FFlagAgeBasedUXHomepageVerificationBannerLockIcon then
        nil
    else
        if not v1 then nil else v1.iconOverride

    return createCommonSocialUpsellBannerConfig(v2)
end