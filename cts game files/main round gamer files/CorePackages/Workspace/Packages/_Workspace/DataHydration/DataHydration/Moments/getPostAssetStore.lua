-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.getPostAssetStore
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createPostAssetStore = require(script.Parent.createPostAssetStore)

return Signals.createComputed(function(a1) -- Line: 8; upvalues: createPostAssetStore (val)
    return createPostAssetStore()
end)