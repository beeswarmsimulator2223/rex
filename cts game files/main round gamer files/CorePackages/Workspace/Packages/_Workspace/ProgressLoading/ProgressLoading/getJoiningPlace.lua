-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.getJoiningPlace
-- Decompile time: 1.54 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local EngineFeatureEnableDeferredAssetManagerService = require(ProgressLoading.Flags.EngineFeatureEnableDeferredAssetManagerService)
local DeferredAssetManagerService = if not EngineFeatureEnableDeferredAssetManagerService then
    nil
else
    game:GetService("DeferredAssetManagerService")

return {
    getJoiningPlaceId = function()
        -- Line: 11
        -- upvalues: EngineFeatureEnableDeferredAssetManagerService (val), DeferredAssetManagerService (val)
        if EngineFeatureEnableDeferredAssetManagerService and DeferredAssetManagerService then
            return DeferredAssetManagerService.JoiningPlaceId or 0
        end

        return 0
    end,
    getJoiningUniverseId = function()
        -- Line: 18
        -- upvalues: EngineFeatureEnableDeferredAssetManagerService (val), DeferredAssetManagerService (val)
        if EngineFeatureEnableDeferredAssetManagerService and DeferredAssetManagerService then
            return DeferredAssetManagerService.JoiningUniverseId or 0
        end

        return 0
    end,
}