-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorGroups.getCreatorGroupsStore
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createCreatorGroupsStore = require(script.Parent.createCreatorGroupsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createCreatorGroupsStore (val)
    return createCreatorGroupsStore()
end)