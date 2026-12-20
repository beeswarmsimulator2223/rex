-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Hooks.useMomentProgress
-- Decompile time: 1.44 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local MomentContext = require(script.Parent.Parent.MomentContext)
local u15 = {time = 0, duration = 0, ratio = 0}

return function() -- Line: 20; upvalues: MomentContext (val), Signals (val), u15 (val)
    local u2 = MomentContext.useMoment()
    return (Signals.createComputed(function(a1) -- Line: 23; upvalues: u2 (val), u15 (upval)
        local controller = u2.controller

        if controller == nil then
            return u15
        end

        local v1 = controller.getPosition(a1)
        local duration = controller.getState(a1).duration

        if duration <= 0 then
            return u15
        end

        return {time = v1, duration = duration, ratio = v1 / duration}
    end))
end