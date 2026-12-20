-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useLatestCapture
-- Decompile time: 1.19 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetLatestCaptureStore = require(Parent_2.Stores.GetLatestCaptureStore)

require(Parent_2.Types)

return function() -- Line: 11; upvalues: React (val), GetLatestCaptureStore (val), Signals (val)
    local v1, u4 = React.useState(function() -- Line: 12; upvalues: GetLatestCaptureStore (upval)
        return GetLatestCaptureStore(false).getLatestCapture(false)
    end)
    React.useEffect(
        function() -- Line: 16; upvalues: Signals (upval), u4 (val), GetLatestCaptureStore (upval)
            return Signals.createEffect(function(a1) -- Line: 17; upvalues: u4 (upval), GetLatestCaptureStore (upval)
                u4(GetLatestCaptureStore(a1).getLatestCapture(a1))
            end)
        end,
        {}
    )

    return v1
end