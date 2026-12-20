-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useTurnStepCounterViewModel
-- Decompile time: 2.38 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local summarizeSteps = require(BuildExperience.Telemetry.summarizeSteps)
local useStepRows = (require(script.Parent.useStepRows)).useStepRows

return function(a1)
    -- Line: 18
    -- upvalues: React (val), TurnWorkTelemetryContext (val), useStepRows (val), summarizeSteps (val)
    -- types: a1: table
    local u4 = React.useContext(TurnWorkTelemetryContext)
    local u7 = useStepRows(a1.segment)
    local v1 = {u7}
    local u13 = React.useMemo(
        function() -- Line: 21; upvalues: summarizeSteps (upval), u7 (val)
            return summarizeSteps.summarizeSteps(u7)
        end,
        v1
    )
    local key = a1.segment.key
    local v2 = {u4, key, u13}

    React.useLayoutEffect(
        function() -- Line: 25; upvalues: u4 (val), key (val), u13 (val)
            if u4 ~= nil then
                u4.setSegmentSteps(key, u13)
            end

            return function() -- Line: 29; upvalues: u4 (upval), key (upval)
                if u4 ~= nil then
                    u4.setSegmentSteps(key, nil)
                end
            end
        end,
        v2
    )
end