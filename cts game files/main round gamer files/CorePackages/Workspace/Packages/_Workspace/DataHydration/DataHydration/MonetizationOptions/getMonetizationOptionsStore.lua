-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MonetizationOptions.getMonetizationOptionsStore
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createMonetizationOptionsStore = require(script.Parent.createMonetizationOptionsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createMonetizationOptionsStore (val)
    return createMonetizationOptionsStore()
end)