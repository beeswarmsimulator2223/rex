-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorCredit.getCreatorCreditStore
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createCreatorCreditStore = require(script.Parent.createCreatorCreditStore)

require(script.Parent.types)

return Signals.createComputed(function() -- Line: 11; upvalues: createCreatorCreditStore (val)
    return createCreatorCreditStore()
end)