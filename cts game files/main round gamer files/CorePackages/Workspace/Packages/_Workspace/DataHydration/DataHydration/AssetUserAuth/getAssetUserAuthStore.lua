-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AssetUserAuth.getAssetUserAuthStore
-- Decompile time: 0.83 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createAssetUserAuthStore = require(script.Parent.createAssetUserAuthStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createAssetUserAuthStore (val)
    return createAssetUserAuthStore()
end)