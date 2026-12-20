-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.EditAliasAction
-- Decompile time: 2.46 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SetAlias = require(Parent.SetAlias)
local SocialStopwatch = require(Parent.SocialStopwatch)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.EditAlias] = function(a1)
    -- Line: 13
    -- upvalues: Enums (val), ProfileTypes (val), SocialStopwatch (val), EventNames (val), SetAlias (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.EditAlias]}
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 17
        -- upvalues: SocialStopwatch (upval), a1 (val), EventNames (upval), Enums (upval), SetAlias (upval)
        SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CustomizeNameOpened)

        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonSetAlias,
            {buttonSurface = a1.buttonSurface}
        )

        a1.navigation.navigate(
            Enums.Screens.SetAliasModal,
            {
                profileUserId = a1.profileId,
                origin = SetAlias.Analytics.EntryPoints.ContextualMenu,
            }
        )
    end

    v1.onActivated = v2

    return v1
end

return v1