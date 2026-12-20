-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.getIsPregameLoading
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("ProgressLoading")).Parent
require(Parent.Signals)

local GetDeferredAssetStore = require(script.Parent.GetDeferredAssetStore)

return function(a1) -- Line: 10; upvalues: GetDeferredAssetStore (val)
    local v1 = GetDeferredAssetStore(a1)

    if not v1 then
        return false
    end

    local v2 = true

    if (v1.getDownloadStatus(a1)) ~= Enum.PrefetchDownloadStatus.InProgress then
        v2 = v1.getPregameLoadingScreenOnly(a1)
    end

    return v2
end