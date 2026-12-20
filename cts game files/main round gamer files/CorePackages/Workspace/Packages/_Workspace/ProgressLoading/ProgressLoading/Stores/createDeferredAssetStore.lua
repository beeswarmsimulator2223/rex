-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.createDeferredAssetStore
-- Decompile time: 3.99 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local EngineFeatureEnableDeferredAssetManagerService = require(ProgressLoading.Flags.EngineFeatureEnableDeferredAssetManagerService)
local DeferredAssetManagerService = if not EngineFeatureEnableDeferredAssetManagerService then
    nil
else
    game:GetService("DeferredAssetManagerService")
local Signals = require(Parent.Signals)

return function(a1)
    -- Line: 22
    -- upvalues: DeferredAssetManagerService (val), EngineFeatureEnableDeferredAssetManagerService (val), Signals (val)
    local u2 = a1

    if not u2 then
        u2 = DeferredAssetManagerService
    end

    if not EngineFeatureEnableDeferredAssetManagerService and a1 == nil then
        return {
            getDownloadStatus = function() -- Line: 26
            end,
            getPregameLoadingScreenOnly = function() -- Line: 27
                return false
            end,
            cleanUp = function() -- Line: 30
            end,
        }
    end

    local v1, u18 = Signals.createSignal((u2:GetPrefetchDownloadStatus()))
    local u23 = u2.PrefetchDownloadStatusChanged:Connect(function(a1) -- Line: 35; upvalues: u18 (val)
        u18(a1)
    end)
    local v2, u28 = Signals.createSignal(u2.PregameLoadingScreenOnly)
    local u36 = (u2:GetPropertyChangedSignal("PregameLoadingScreenOnly")):Connect(function()
        -- Line: 43
        -- upvalues: u28 (val), u2 (val)
        u28(u2.PregameLoadingScreenOnly)
    end)

    return {
        getDownloadStatus = v1,
        getPregameLoadingScreenOnly = v2,
        cleanUp = function() -- Line: 50; upvalues: u23 (val), u36 (val)
            u23:Disconnect()
            u36:Disconnect()
        end,
    }
end