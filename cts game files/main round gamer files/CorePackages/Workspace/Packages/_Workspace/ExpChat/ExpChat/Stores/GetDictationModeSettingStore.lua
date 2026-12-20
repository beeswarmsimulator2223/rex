-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetDictationModeSettingStore
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Signals = require(Parent.Signals)
local createDictationModeSettingStore = require(script.createDictationModeSettingStore)

return Signals.createComputed(function() -- Line: 6; upvalues: createDictationModeSettingStore (val)
    return createDictationModeSettingStore()
end)