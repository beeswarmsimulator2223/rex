-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PrivatePlaytesters.IsPrivatePlaytester.getIsPrivatePlaytesterStore
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createIsPrivatePlaytesterStore = require(script.Parent.createIsPrivatePlaytesterStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createIsPrivatePlaytesterStore (val)
    return createIsPrivatePlaytesterStore()
end)