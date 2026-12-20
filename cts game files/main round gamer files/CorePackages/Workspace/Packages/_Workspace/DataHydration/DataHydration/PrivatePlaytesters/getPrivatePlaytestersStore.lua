-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PrivatePlaytesters.getPrivatePlaytestersStore
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createPrivatePlaytestersStore = require(script.Parent.createPrivatePlaytestersStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createPrivatePlaytestersStore (val)
    return createPrivatePlaytestersStore()
end)