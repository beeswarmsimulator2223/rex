-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.useGoalLockedTelemetry
-- Decompile time: 3.45 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local AnalyticsEventContext = require(BuildExperience.Analytics.AnalyticsEventContext)
local AnalyticsPageEvents = require(BuildExperience.Analytics.AnalyticsPageEvents)

require(BuildExperience.Analytics.Goals.GoalLockedActionId)

local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)

return function(a1, a2, a3, a4)
    -- Line: 13
    -- upvalues: React (val), FFlagBuildExperienceEventContextTelemetry (val), AnalyticsEventContext (val)
    -- upvalues: AnalyticsPageEvents (val)
    -- types: a1: number, a2: string
    local u7 = React.useRef({})
    local u13 = if not FFlagBuildExperienceEventContextTelemetry then
        nil
    else
        React.useContext(AnalyticsEventContext)
    local v1 = {a1, a2, a3, a4, u13}

    React.useEffect(
        function()
            -- Line: 25
            -- upvalues: a3 (val), a1 (val), a2 (val), u7 (val), AnalyticsPageEvents (upval), u13 (val), a4 (val)
            local v1

            if a3 ~= nil then
                v1 = ("%*.%*.%*.primary"):format(a1, a2, a3)

                if not u7.current[v1] then
                    u7.current[v1] = true
                    AnalyticsPageEvents.goalCtaImpression(a1, a2, a3, "primary", u13)
                end
            end

            if a4 ~= nil then
                v1 = ("%*.%*.%*.secondary"):format(a1, a2, a4)

                if not u7.current[v1] then
                    u7.current[v1] = true
                    AnalyticsPageEvents.goalCtaImpression(a1, a2, a4, "secondary", u13)
                end
            end
        end,
        v1
    )

    return React.useCallback(
        function(a1_2, a2_2) -- Line: 43; upvalues: AnalyticsPageEvents (upval), a1 (val), a2 (val), u13 (val)
            AnalyticsPageEvents.goalCtaClick(a1, a2, a2_2, a1_2, u13)
        end,
        {a1, a2, u13}
    )
end