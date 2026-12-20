-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.GetDeferredAssetStore
-- Decompile time: 1.22 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local Signals = require(Parent.Signals)
local createDeferredAssetStore = require(script.Parent.createDeferredAssetStore)
local EngineFeatureEnableDeferredAssetManagerService = require(ProgressLoading.Flags.EngineFeatureEnableDeferredAssetManagerService)

return Signals.createComputed(function()
    -- Line: 12
    -- upvalues: EngineFeatureEnableDeferredAssetManagerService (val), createDeferredAssetStore (val)
    if EngineFeatureEnableDeferredAssetManagerService then
        return createDeferredAssetStore()
    end

    return nil
end)