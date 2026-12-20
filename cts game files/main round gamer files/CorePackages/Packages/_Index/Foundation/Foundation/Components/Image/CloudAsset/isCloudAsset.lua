-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Image.CloudAsset.isCloudAsset
-- Decompile time: 0.44 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local Assets = require(Parent.FoundationCloudAssets).Assets

return function(a1) -- Line: 6; upvalues: Assets (val); types: a1: string
    return Assets[a1] ~= nil
end