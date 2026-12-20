-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.UnlockChatAction
-- Decompile time: 4.19 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local SocialUpsell = require(Parent.SocialUpsell)
local ButtonVariant = Foundation.Enums.ButtonVariant
local startFacialAgeEstimation = SocialUpsell.Thunks.startFacialAgeEstimation
local SocialUpsellType = SocialUpsell.Enums.SocialUpsellType
local UpsellEntrySurfaceType = SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.UnlockChat] = function(a1)
    -- Line: 18
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val), startFacialAgeEstimation (val)
    -- upvalues: SocialUpsellType (val), UpsellEntrySurfaceType (val)
    local v1 = {
        variant = ButtonVariant.Emphasis,
        text = a1.localized[Enums.ProfileActions.UnlockChat],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 23
        -- upvalues: a1 (val), EventNames (upval), startFacialAgeEstimation (upval), SocialUpsellType (upval)
        -- upvalues: UpsellEntrySurfaceType (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonUnlockChat,
            {buttonSurface = a1.buttonSurface}
        )

        a1.dispatch(startFacialAgeEstimation(SocialUpsellType.FacialAgeEstimation .. UpsellEntrySurfaceType.ProfileActionBar, nil, nil, UpsellEntrySurfaceType.ProfileActionBar, false))
    end

    v1.onActivated = v2

    return v1
end

return v1