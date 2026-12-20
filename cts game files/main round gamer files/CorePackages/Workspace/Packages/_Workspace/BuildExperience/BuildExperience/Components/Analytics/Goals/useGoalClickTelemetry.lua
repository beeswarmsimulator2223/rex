-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.useGoalClickTelemetry
-- Decompile time: 0.82 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local AnalyticsEventContext = require(BuildExperience.Analytics.AnalyticsEventContext)
local AnalyticsPageEvents = require(BuildExperience.Analytics.AnalyticsPageEvents)
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)

return function(a1)
    -- Line: 10
    -- upvalues: FFlagBuildExperienceEventContextTelemetry (val), React (val), AnalyticsEventContext (val)
    -- upvalues: AnalyticsPageEvents (val)
    -- types: a1: number
    local u6 = if not FFlagBuildExperienceEventContextTelemetry then
        nil
    else
        React.useContext(AnalyticsEventContext)
    return React.useCallback(
        function(a1_2) -- Line: 14; upvalues: AnalyticsPageEvents (upval), a1 (val), u6 (val); types: a1_2: string
            AnalyticsPageEvents.goalClick(a1, a1_2, u6)
        end,
        {a1, u6}
    )
end