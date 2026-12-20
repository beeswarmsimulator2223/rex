-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Components.useMomentMediaController
-- Decompile time: 0.96 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(MomentsCommon.Media.MediaTypes)

local MediaPreloadProvider = require(MomentsCommon.Media.Components.MediaPreloadProvider)
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 28
    -- upvalues: MediaPreloadProvider (val), React (val), Signals (val), useSignalState (val)
    -- types: a1: string
    local u3 = MediaPreloadProvider.useMediaControllerProvider()
    return useSignalState(
        (React.useMemo(
            function() -- Line: 35; upvalues: Signals (upval), u3 (val), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 36; upvalues: u3 (upval), a1 (upval)
                    if u3 == nil then
                        return nil
                    end

                    return (u3.getControllerMap(a1_2))[a1]
                end)
            end,
            {u3, a1}
        ))
    )
end