-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AvatarInventory.getAvatarInventoryStore
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createAvatarInventoryStore = require(script.Parent.createAvatarInventoryStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createAvatarInventoryStore (val)
    return createAvatarInventoryStore()
end)