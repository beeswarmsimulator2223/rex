-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Utils.createCommonSocialUpsellBannerConfig
-- Decompile time: 1.77 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local Foundation = require(Parent.Foundation)

require(SocialUpsell.Types)

local SocialUpsellType = require(SocialUpsell.Enum.SocialUpsellType)
local isCompactUpsellBanner = require(script.Parent.isCompactUpsellBanner)
local ShieldCheck = Foundation.Enums.IconName.ShieldCheck
local SpeechBubbleAlignCenter = Foundation.Enums.IconName.SpeechBubbleAlignCenter

local function getBannerIcon(a1)
    -- Line: 16
    -- upvalues: SocialUpsellType (val), isCompactUpsellBanner (val), ShieldCheck (val), SpeechBubbleAlignCenter (val)
    if a1.image then
        return nil
    end

    if a1.icon then
        return a1.icon
    end

    if a1.type == SocialUpsellType.FacialAgeEstimation then
        if isCompactUpsellBanner(a1) then
            return ShieldCheck
        end

        return SpeechBubbleAlignCenter
    end

    if a1.type == SocialUpsellType.ConversationFacialAgeEstimation then
        return nil
    end

    return nil
end

return function(a1)
    -- Line: 32
    -- upvalues: SocialUpsellType (val), isCompactUpsellBanner (val), ShieldCheck (val), SpeechBubbleAlignCenter (val)
    a1.icon = if not a1.image then
        if not a1.icon then
            if a1.type ~= SocialUpsellType.FacialAgeEstimation then
                if a1.type ~= SocialUpsellType.ConversationFacialAgeEstimation then nil else nil
            else
                if not isCompactUpsellBanner(a1) then SpeechBubbleAlignCenter else ShieldCheck
        else
            a1.icon
    else
        nil
    return a1
end