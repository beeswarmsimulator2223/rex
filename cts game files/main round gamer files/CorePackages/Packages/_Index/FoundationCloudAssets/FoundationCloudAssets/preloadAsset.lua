-- Script path: game:GetService("CorePackages").Packages._Index.FoundationCloudAssets.FoundationCloudAssets.preloadAsset
-- Decompile time: 1.12 ms

local ConsolidatedAssets = require(script.Parent.Generated.ConsolidatedAssets)
local ContentProvider = game:GetService("ContentProvider")

return function(a1) -- Line: 5; upvalues: ConsolidatedAssets (val), ContentProvider (val); types: a1: string
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Image = ConsolidatedAssets[a1].assetId

    task.spawn(function() -- Line: 11; upvalues: ContentProvider (upval), ImageLabel (val)
        ContentProvider:PreloadAsync({ImageLabel})
        ImageLabel:Destroy()
    end)
end