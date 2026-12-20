-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useIsPlaying
-- Decompile time: 1.66 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local MomentContext = require(Moments.Components.Feed.Items.Moment.MomentContext)
local useSignalState = SignalsReact.useSignalState

return function() -- Line: 12; upvalues: MomentContext (val), React (val), Signals (val), useSignalState (val)
    local controller = MomentContext.useMoment().controller
    return useSignalState(
        (React.useMemo(
            function() -- Line: 16; upvalues: Signals (upval), controller (val)
                return Signals.createComputed(function(a1) -- Line: 17; upvalues: controller (upval)
                    if controller == nil then
                        return false
                    end

                    return controller.getState(a1).isPlaying
                end)
            end,
            {controller}
        ))
    )
end