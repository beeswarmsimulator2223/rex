-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.useGoalsSectionTelemetry
-- Decompile time: 2.58 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Analytics.AnalyticsWindow)

local AnalyticsEventContext = require(BuildExperience.Analytics.AnalyticsEventContext)
local AnalyticsPageEvents = require(BuildExperience.Analytics.AnalyticsPageEvents)
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)

require(script.Parent.useGoalsSectionViewModel)

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: React (val), FFlagBuildExperienceEventContextTelemetry (val), AnalyticsEventContext (val)
    -- upvalues: AnalyticsPageEvents (val)
    -- types: a1: number, a3: boolean, a4: table
    local u7 = React.useRef({})
    local u13 = if not FFlagBuildExperienceEventContextTelemetry then
        nil
    else
        React.useContext(AnalyticsEventContext)
    local v1 = {a3, a4, a1, a2, u13}

    React.useEffect(
        function()
            -- Line: 25
            -- upvalues: a3 (val), a4 (val), a1 (val), a2 (val), u7 (val), AnalyticsPageEvents (upval), u13 (val)
            local v1, v2

            if not a3 then
                return
            end

            local v3 = nil
            local v4 = nil

            for i, j in a4, v3, v4 do
                v1 = if not j.isLocked then "unlocked" else "locked"
                v2 = ("%*.%*.%*.%*"):format(a1, a2, j.goal.id, v1)

                if not u7.current[v2] then
                    u7.current[v2] = true
                    AnalyticsPageEvents.goalImpression(a1, j.goal.id, v1, a2, u13)
                end
            end
        end,
        v1
    )
end