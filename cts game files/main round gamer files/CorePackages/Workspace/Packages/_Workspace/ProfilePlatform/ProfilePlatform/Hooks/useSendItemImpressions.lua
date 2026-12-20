-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useSendItemImpressions
-- Decompile time: 5.72 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactAnalytics = require(Parent.RoactServiceTags).RoactAnalytics
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local SendItemImpressions = (require(Parent.UnifiedLogging)).SendItemImpressions
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)

return function(a1, a2, a3, a4, a5)
    -- Line: 19
    -- upvalues: useRoactService (val), AppEventIngestService (val), RoactAnalytics (val), AppPage (val)
    -- upvalues: useProfileAnalyticsContext (val), React (val), EventNames (val), SendItemImpressions (val)
    -- types: a1: table, a2: number, a3: string, a4: number, a5: string
    local u7 = useRoactService(AppEventIngestService)
    local u10 = useRoactService(RoactAnalytics)
    local ProfilePlatform = AppPage.ProfilePlatform
    local u14 = useProfileAnalyticsContext()

    return React.useCallback(
        function(a1_2)
            -- Line: 31
            -- upvalues: u14 (val), EventNames (upval), a5 (val), SendItemImpressions (upval), u7 (val), u10 (val)
            -- upvalues: a1 (val), a2 (val), ProfilePlatform (val), a3 (val), a4 (val)
            u14.fireAnalyticsEvent(
                EventNames.ProfileImpressionsSent,
                {component = a5}
            )

            if SendItemImpressions and SendItemImpressions.sendFromProfile then
                SendItemImpressions.sendFromProfile(u7, u10, a1_2, a1, a2, ProfilePlatform, a3, a4, a5)
            end
        end,
        {u10, a4, a5, a3, u7, ProfilePlatform, a1, a2, SendItemImpressions}
    )
end