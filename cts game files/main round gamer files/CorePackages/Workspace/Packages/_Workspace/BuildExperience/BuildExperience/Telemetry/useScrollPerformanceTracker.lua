-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.useScrollPerformanceTracker
-- Decompile time: 1.68 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local createScrollIntervalPerformanceTracker = (require(Parent.IntervalPerformanceTracker)).createScrollIntervalPerformanceTracker

return function(a1, a2)
    -- Line: 9
    -- upvalues: React (val), createScrollIntervalPerformanceTracker (val)
    -- types: a1: string
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 10; upvalues: a2 (val), createScrollIntervalPerformanceTracker (upval), a1 (val)
            local current = a2.current

            if current == nil then
                return
            end

            local u5 = createScrollIntervalPerformanceTracker(a1, current)
            local u13 = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(u5.onScrollTick)

            return function() -- Line: 19; upvalues: u13 (val), u5 (val)
                u13:Disconnect()
                u5.cleanup()
            end
        end,
        v1
    )
end