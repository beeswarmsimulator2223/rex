-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AvatarBackground.getAvatarBackgroundStore
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createAvatarBackgroundStore = require(script.Parent.createAvatarBackgroundStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createAvatarBackgroundStore (val)
    return createAvatarBackgroundStore()
end)