-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.ViewPlatformProfileAction
-- Decompile time: 4.11 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local FFlagEnablePlatformProfileContextualMenuOption = (require(Parent.SharedFlags)).FFlagEnablePlatformProfileContextualMenuOption
local getPlatformFriendsService = require(ProfilePlatform.Utils.getPlatformFriendsService)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local v1 = {}
local ViewPlatformProfile = Enums.ProfileActions.ViewPlatformProfile
v1[ViewPlatformProfile] = if not FFlagEnablePlatformProfileContextualMenuOption then
    nil
else
    function(a1)
        -- Line: 15
        -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), getPlatformFriendsService (val)
        local profilePlatformId = a1.profileWrapperContext.profilePlatformId

        if profilePlatformId and profilePlatformId ~= "" then
            local v1 = {text = a1.localized[Enums.ProfileActions.ViewPlatformProfile]}
            local v2 = {}

            v2[ProfileTypes.User] = function()
                -- Line: 24
                -- upvalues: a1 (val), EventNames (upval), getPlatformFriendsService (upval)
                a1.analytics.fireAnalyticsEvent(
                    EventNames.ContextualMenuButtonViewPlatformProfile,
                    {buttonSurface = a1.buttonSurface}
                )

                getPlatformFriendsService:ShowProfile(a1.profileWrapperContext.profilePlatformId)
            end

            v1.onActivated = v2

            return v1
        end

        return nil
    end

return v1