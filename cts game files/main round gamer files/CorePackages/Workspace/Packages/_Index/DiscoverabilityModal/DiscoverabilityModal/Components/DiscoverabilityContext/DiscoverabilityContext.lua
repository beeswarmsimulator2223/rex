-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Components.DiscoverabilityContext.DiscoverabilityContext
-- Decompile time: 1.72 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Constants = require(Parent.Common.Constants)
local React = dependencies.React
local DiscoverabilityModalAnalyticsContext = require(Parent.Analytics.DiscoverabilityModalAnalyticsContext)
local setupFireAnalyticsEvents = require(Parent.Analytics.setupFireAnalyticsEvents)
local AnalyticsService = require(Parent.Analytics.AnalyticsService)
local useSelector = dependencies.Hooks.useSelector

return function(a1)
    -- Line: 11
    -- upvalues: useSelector (val), React (val), DiscoverabilityModalAnalyticsContext (val)
    -- upvalues: setupFireAnalyticsEvents (val), AnalyticsService (val), Constants (val)
    return function(a1_2)
        -- Line: 12
        -- upvalues: useSelector (upval), React (upval), DiscoverabilityModalAnalyticsContext (upval)
        -- upvalues: setupFireAnalyticsEvents (upval), AnalyticsService (upval), Constants (upval), a1 (val)
        local v1 = useSelector(function(a1) -- Line: 13
            return a1.LocalUserId
        end)
        local createElement = React.createElement
        local Provider = DiscoverabilityModalAnalyticsContext.Provider
        local v2 = {}
        local v3 = {}
        local v4 = setupFireAnalyticsEvents
        local v5 = {analytics = AnalyticsService}
        local v6 = {uid = v1}
        local entryPoint = if not a1_2.navigation then
            a1_2.entryPoint
        else
            a1_2.navigation.getParam(Constants.ENTRY_POINT)
        v6.entry = entryPoint
        v5.defaultAnalyticsInfo = v6
        v3.fireAnalyticsEvent = v4(v5)
        v2.value = v3

        return createElement(
            Provider,
            v2,
            {React.createElement(a1, a1_2)}
        )
    end
end