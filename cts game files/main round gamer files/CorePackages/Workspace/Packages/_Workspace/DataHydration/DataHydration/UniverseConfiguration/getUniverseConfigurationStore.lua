-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseConfiguration.getUniverseConfigurationStore
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createUniverseConfigurationStore = require(script.Parent.createUniverseConfigurationStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createUniverseConfigurationStore (val)
    return createUniverseConfigurationStore()
end)