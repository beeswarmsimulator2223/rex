-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.loadFoundationCloudAsset
-- Decompile time: 1.18 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Assets = FoundationCloudAssets.Assets
local preloadAsset = FoundationCloudAssets.preloadAsset
local u17 = require(AppChat.Logger):new("loadFoundationCloudAsset")

return function(a1) -- Line: 12; upvalues: preloadAsset (val), Assets (val), u17 (val); types: a1: string
    preloadAsset(a1)

    local v1 = Assets[a1]

    if v1 then
        return v1.assetId, v1.size
    end

    u17:error("FoundationCloudAsset not found: %s", a1)

    return "", {X = 0, Y = 0}
end