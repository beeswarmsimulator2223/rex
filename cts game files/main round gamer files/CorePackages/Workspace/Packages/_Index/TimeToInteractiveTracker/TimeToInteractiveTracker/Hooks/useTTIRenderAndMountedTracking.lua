-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Hooks.useTTIRenderAndMountedTracking
-- Decompile time: 1.07 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local React = require(Parent.React)
local constants = require(TimeToInteractiveTracker.Milestones.constants)

require(TimeToInteractiveTracker.Milestones.types)

return function(a1) -- Line: 25; upvalues: React (val), constants (val); types: a1: function
    return function(a1_2) -- Line: 26; upvalues: React (upval), a1 (val), constants (upval); types: a1_2: string
        local v1 = React.useRef(false)

        if not v1.current then
            v1.current = true
            a1(a1_2, constants.RenderStarted)
        end

        React.useEffect(
            function() -- Line: 34; upvalues: a1 (upval), a1_2 (val), constants (upval)
                a1(a1_2, constants.SurfaceMounted)
            end,
            {}
        )
    end
end