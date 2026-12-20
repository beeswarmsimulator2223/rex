-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.useScrollPerformanceTracker
-- Decompile time: 0.90 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local createScrollIntervalPerformanceTracker = (require(Parent.IntervalPerformanceTracker)).createScrollIntervalPerformanceTracker

return function(a1, a2)
    -- Line: 10
    -- upvalues: React (val), createScrollIntervalPerformanceTracker (val)
    -- types: a1: string?, a2: userdata?
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 11; upvalues: a1 (val), a2 (val), createScrollIntervalPerformanceTracker (upval)
            if a1 ~= nil and a2 ~= nil then
                local u5 = createScrollIntervalPerformanceTracker(a1, a2)
                local u14 = (a2:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                    -- Line: 17
                    -- upvalues: a2 (upval), u5 (val)
                    if a2.Visible then
                        u5.onScrollTick()
                    end
                end)

                return function() -- Line: 24; upvalues: u14 (val), u5 (val)
                    u14:Disconnect()
                    u5.cleanup()
                end
            end
        end,
        v1
    )
end