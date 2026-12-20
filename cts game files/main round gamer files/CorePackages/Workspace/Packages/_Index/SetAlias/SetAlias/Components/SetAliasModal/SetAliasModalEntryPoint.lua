-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Components.SetAliasModal.SetAliasModalEntryPoint
-- Decompile time: 1.15 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local dependencies = require(Parent_2.dependencies)
local React = dependencies.React
local useLocalUserId = dependencies.Hooks.useLocalUserId
local Analytics = require(Parent_2.Analytics)
local Constants = require(Parent_2.Common.Constants)
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService
local SetAliasModalContainer = require(script.Parent.SetAliasModalContainer)

return function(a1)
    -- Line: 15
    -- upvalues: useLocalUserId (val), React (val), Analytics (val), DefaultAnalyticsService (val), Constants (val)
    -- upvalues: SetAliasModalContainer (val)
    return React.createElement(
        Analytics.Context.Provider,
        {
            value = {
                fireAnalyticsEvent = Analytics.setupFireAnalyticsEvents({
                    analytics = DefaultAnalyticsService,
                    infoForAllEvents = {
                        uid = useLocalUserId(),
                        origin = a1.navigation.getParam(Constants.ORIGIN),
                    },
                }),
            },
        },
        {React.createElement(SetAliasModalContainer, a1)}
    )
end