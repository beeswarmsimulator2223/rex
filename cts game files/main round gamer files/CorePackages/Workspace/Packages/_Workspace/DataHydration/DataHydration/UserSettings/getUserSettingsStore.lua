-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UserSettings.getUserSettingsStore
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createUserSettingsStore = require(script.Parent.createUserSettingsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createUserSettingsStore (val)
    return createUserSettingsStore()
end)