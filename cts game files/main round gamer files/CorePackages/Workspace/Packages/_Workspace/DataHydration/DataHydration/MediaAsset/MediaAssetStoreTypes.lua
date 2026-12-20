-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MediaAsset.MediaAssetStoreTypes
-- Decompile time: 1.06 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local t = require(Parent.t)

require(DataHydration.DataHydrationTypes)

return {
    mediaAssetResponseItemValidator = t.interface({
        imageId = t.optional(t.union(t.number, t.string)),
        assetTypeId = t.optional(t.number),
        videoId = t.optional(t.union(t.number, t.string)),
        videoHash = t.optional(t.string),
        videoTitle = t.optional(t.string),
    }),
}