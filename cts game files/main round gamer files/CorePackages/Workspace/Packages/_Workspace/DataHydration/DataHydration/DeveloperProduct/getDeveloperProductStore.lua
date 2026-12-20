-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.DeveloperProduct.getDeveloperProductStore
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createDeveloperProductStore = require(script.Parent.createDeveloperProductStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createDeveloperProductStore (val)
    return createDeveloperProductStore()
end)