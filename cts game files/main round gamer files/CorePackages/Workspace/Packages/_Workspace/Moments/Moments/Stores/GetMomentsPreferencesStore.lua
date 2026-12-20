-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsPreferencesStore
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createMomentsPreferencesStore = require(script.createMomentsPreferencesStore)

return Signals.createComputed(function(a1) -- Line: 14; upvalues: createMomentsPreferencesStore (val)
    return createMomentsPreferencesStore()
end)