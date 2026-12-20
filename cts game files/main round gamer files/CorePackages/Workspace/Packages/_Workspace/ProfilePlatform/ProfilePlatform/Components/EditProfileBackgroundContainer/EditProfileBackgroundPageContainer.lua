-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.EditProfileBackgroundContainer.EditProfileBackgroundPageContainer
-- Decompile time: 5.19 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local EditProfileBackground = require(Parent.EditProfileBackground)
local refreshProfilePlatformUserInfo = require(ProfilePlatform.Networking.refreshProfilePlatformUserInfo)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local Enums = require(ProfilePlatform.Common.Enums)
local DefaultAnalyticsService = require(Parent.SocialLuaAnalytics).Analytics.DefaultAnalyticsService
local Analytics = (require(Parent.EditProfileBackground)).Analytics

return function(a1)
    -- Line: 17
    -- upvalues: useDispatch (val), useLocalUserId (val), useProfileJsonComponent (val), Enums (val), React (val)
    -- upvalues: refreshProfilePlatformUserInfo (val), Analytics (val), DefaultAnalyticsService (val)
    -- upvalues: EditProfileBackground (val)
    local u2 = useDispatch()
    local u4 = useLocalUserId()

    return React.createElement(
        Analytics.Context.Provider,
        {
            value = {
                fireAnalyticsEvent = Analytics.setupFireAnalyticsEvents({
                    analytics = {
                        EventStream = DefaultAnalyticsService.EventStream,
                        Telemetry = DefaultAnalyticsService.Telemetry,
                    },
                    infoForAllEvents = {uid = tostring(u4)},
                }),
            },
        },
        {
            React.createElement(
                EditProfileBackground.EditProfileBackgroundPage,
                {
                    onBackgroundChanged = React.useCallback(function()
                        -- Line: 23
                        -- upvalues: u2 (val), refreshProfilePlatformUserInfo (upval), u4 (val)
                        u2(refreshProfilePlatformUserInfo((tostring(u4))))
                    end),
                    profileBackgroundData = useProfileJsonComponent(Enums.Components.ProfileBackground),
                }
            ),
        }
    )
end