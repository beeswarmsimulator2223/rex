-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Stores.GetLatestCaptureStore
-- Decompile time: 0.64 ms

local Parent = script.Parent.Parent.Parent
local Signals = require(Parent.Signals)
local createLatestCaptureStore = require(script.createLatestCaptureStore)

return Signals.createComputed(function(a1) -- Line: 8; upvalues: createLatestCaptureStore (val)
    return createLatestCaptureStore()
end)