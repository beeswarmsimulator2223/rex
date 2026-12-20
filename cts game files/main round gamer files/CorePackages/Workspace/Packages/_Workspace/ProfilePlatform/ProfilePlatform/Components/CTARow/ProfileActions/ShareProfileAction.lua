-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.ShareProfileAction
-- Decompile time: 4.28 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local ProfileSharePolicyEnum = require(Parent.ProfileShareLinks).Enums.ProfileSharePolicyEnum
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.ShareProfile] = function(a1)
    -- Line: 24
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val), ProfileSharePolicyEnum (val)
    -- upvalues: default (val), Contexts (val), SetCurrentToastMessage (val), TextKeys (val)
    local v1 = {
        variant = ButtonVariant.Standard,
        text = a1.localized[Enums.ProfileActions.ShareProfile],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 29
        -- upvalues: a1 (val), EventNames (upval), ProfileSharePolicyEnum (upval), default (upval), Contexts (upval)
        -- upvalues: SetCurrentToastMessage (upval), TextKeys (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonShareProfile,
            {buttonSurface = a1.buttonSurface}
        )

        if a1.profileShareLink.policy ~= ProfileSharePolicyEnum.Disabled then
            a1.profileShareLink.onActivated()
            return
        end

        default:setClipboardText({
            context = Contexts.ProfileCard,
            text = string.format("%s/%s", a1.PROFILE_SHARE_LINK_URL, a1.profileId),
        })

        a1.dispatch(
            SetCurrentToastMessage({toastMessage = TextKeys.LinkCopied})
        )
    end

    v1.onActivated = v2

    return v1
end

return v1