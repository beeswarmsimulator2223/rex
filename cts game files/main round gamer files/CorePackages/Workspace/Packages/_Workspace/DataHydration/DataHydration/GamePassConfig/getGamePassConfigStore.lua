-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePassConfig.getGamePassConfigStore
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createGamePassConfigStore = require(script.Parent.createGamePassConfigStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createGamePassConfigStore (val)
    return createGamePassConfigStore()
end)