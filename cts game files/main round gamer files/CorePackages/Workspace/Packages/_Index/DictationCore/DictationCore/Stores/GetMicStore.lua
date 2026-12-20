-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Stores.GetMicStore
-- Decompile time: 0.49 ms

local Parent = (script:FindFirstAncestor("DictationCore")).Parent
local Signals = require(Parent.Signals)
local createMicStore = require(script.createMicStore)

return Signals.createComputed(function() -- Line: 6; upvalues: createMicStore (val)
    return createMicStore()
end)