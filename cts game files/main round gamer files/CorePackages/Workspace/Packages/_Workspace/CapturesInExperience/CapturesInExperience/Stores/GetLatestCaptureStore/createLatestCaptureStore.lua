-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Stores.GetLatestCaptureStore.createLatestCaptureStore
-- Decompile time: 1.17 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)

require(Parent_2.Types)

return function() -- Line: 19; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(nil)
    local v2, u9 = Signals.createSignal(nil)

    return {
        getLatestCapture = v1,
        getLatestCaptureFilePath = v2,
        setLatestCapture = function(a1, a2) -- Line: 26; upvalues: u9 (val), u4 (val); types: a2: string?
            u9(a2)
            u4(a1)
        end,
        clearLatestCapture = function() -- Line: 30; upvalues: u9 (val), u4 (val)
            u9(nil)
            u4(nil)
        end,
    }
end