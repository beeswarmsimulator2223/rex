-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Constants
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceRodux")).Parent
local ASSET_TYPE_NAME_TO_ID_STRING = require(Parent.AvatarExperienceCommon).Constants.ASSET_TYPE_NAME_TO_ID_STRING
local v1 = {LCTops = "LCTops", LCBottoms = "LCBottoms"}
local v2 = {}
v2[v1.LCTops] = {
    ASSET_TYPE_NAME_TO_ID_STRING.ShirtAccessory,
    ASSET_TYPE_NAME_TO_ID_STRING.TShirtAccessory,
    ASSET_TYPE_NAME_TO_ID_STRING.SweaterAccessory,
}
v2[v1.LCBottoms] = {
    ASSET_TYPE_NAME_TO_ID_STRING.PantsAccessory,
    ASSET_TYPE_NAME_TO_ID_STRING.ShortsAccessory,
    ASSET_TYPE_NAME_TO_ID_STRING.DressSkirtAccessory,
}
local v3 = {}
local v4 = nil
local v5 = nil

for i, j in v2, v4, v5 do
    for k, n in j do
        v3[n] = i
    end
end

return {AssetCategory = v1, AssetCategoryToAssetTypes = v2, AssetTypeToAssetCategory = v3}