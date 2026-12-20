-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.EditUsernameWrapper.EditUsernameAnalyticsWrapper
-- Decompile time: 0.90 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local EditProfileIXP = require(EditProfile.Flags.EditProfileIXP)
local Analytics = require(EditProfile.Analytics)
local DefaultAnalyticsService = require(Parent.SocialLuaAnalytics).Analytics.DefaultAnalyticsService
local EditUsernameWrapper = require(script.Parent.EditUsernameWrapper)

return function(a1)
    -- Line: 13
    -- upvalues: useLocalUserId (val), EditProfileIXP (val), React (val), Analytics (val), DefaultAnalyticsService (val)
    -- upvalues: EditUsernameWrapper (val)
    local v1 = useLocalUserId()

    if EditProfileIXP.useIsExperimentEnabled() then
        return React.createElement(
            Analytics.Context.Provider,
            {
                value = {
                    fireAnalyticsEvent = Analytics.setupFireAnalyticsEvents({analytics = DefaultAnalyticsService, infoForAllEvents = {uid = v1}}),
                },
            },
            {React.createElement(EditUsernameWrapper, a1)}
        )
    end

    return React.createElement(EditUsernameWrapper, a1)
end