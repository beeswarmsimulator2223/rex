-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.EditProfileAction
-- Decompile time: 4.46 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local SharedFlags = require(Parent.SharedFlags)
local ButtonVariant = Foundation.Enums.ButtonVariant
local refreshProfilePlatformUserInfo = require(ProfilePlatform.Networking.refreshProfilePlatformUserInfo)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagMoveInExperienceModeToEditProfile = SharedFlags.FFlagMoveInExperienceModeToEditProfile
local FFlagAXEnableProfileTab = SharedFlags.FFlagAXEnableProfileTab
local v1 = {}

v1[Enums.ProfileActions.EditProfile] = function(a1)
    -- Line: 19
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val), FFlagAXEnableProfileTab (val)
    -- upvalues: refreshProfilePlatformUserInfo (val), FFlagMoveInExperienceModeToEditProfile (val)
    local v1 = {
        variant = ButtonVariant.Standard,
        text = a1.localized[Enums.ProfileActions.EditProfile],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 24
        -- upvalues: a1 (val), EventNames (upval), Enums (upval), FFlagAXEnableProfileTab (upval)
        -- upvalues: refreshProfilePlatformUserInfo (upval), FFlagMoveInExperienceModeToEditProfile (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonOpenEditProfilePage,
            {buttonSurface = a1.buttonSurface}
        )

        local navigate = a1.navigation.navigate
        local EditProfilePage = Enums.Screens.EditProfilePage
        local v1 = {
            fullBleed = if not FFlagAXEnableProfileTab then
                nil
            else
                a1.profileWrapperContext.forceFullView == true,
            navigateToEditUsername = function(a1_2) -- Line: 36; upvalues: a1 (upval), refreshProfilePlatformUserInfo (upval)
                a1.navigateTo.editUsername({
                    showToast = a1_2,
                    onUsernameChanged = function() -- Line: 39; upvalues: a1 (upval), refreshProfilePlatformUserInfo (upval)
                        a1.dispatch(refreshProfilePlatformUserInfo(a1.profileId))
                    end,
                })
            end,
            onIdentityChange = function() -- Line: 44; upvalues: a1 (upval), refreshProfilePlatformUserInfo (upval)
                a1.dispatch(refreshProfilePlatformUserInfo(a1.profileId))
            end,
        }
        v1.onToggleInExperienceMode = if not FFlagMoveInExperienceModeToEditProfile then
            nil
        else
            function() -- Line: 48; upvalues: a1 (upval), refreshProfilePlatformUserInfo (upval), EventNames (upval)
                a1.dispatch(refreshProfilePlatformUserInfo(a1.profileId))

                a1.analytics.fireAnalyticsEvent(
                    EventNames.ToggleInExperienceModeButton,
                    {}
                )
            end

        navigate(EditProfilePage, v1)
    end

    v1.onActivated = v2

    return v1
end

return v1