-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useImageLoadingState
-- Decompile time: 1.15 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local useAssetFetchStatus = require(Parent.RoactUtils).Hooks.useAssetFetchStatus

return function(a1) -- Line: 21; upvalues: useAssetFetchStatus (val); types: a1: string?
    return (useAssetFetchStatus(a1)) == Enum.AssetFetchStatus.Success
end