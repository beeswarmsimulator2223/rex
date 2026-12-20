-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Engagement.useEngagementToastSurface
-- Decompile time: 1.67 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetNextToastCoordinator = require(Moments.Engagement.GetNextToastCoordinator)

return function(a1, a2)
    -- Line: 23
    -- upvalues: React (val), Signals (val), GetNextToastCoordinator (val)
    -- types: a1: boolean, a2: boolean
    local u6 = React.useMemo(
        function() -- Line: 26; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(false)
            return {get = v1, set = v2}
        end,
        {}
    )
    local v1 = {u6, a2}

    React.useEffect(
        function() -- Line: 32; upvalues: u6 (val), a2 (val)
            u6.set(a2)
        end,
        v1
    )

    v1 = {u6, a1}
    React.useEffect(
        function() -- Line: 36; upvalues: a1 (val), GetNextToastCoordinator (upval), u6 (val)
            if not a1 then
                return nil
            end

            return GetNextToastCoordinator(false).markSurfaceVisible(u6.get)
        end,
        v1
    )
end