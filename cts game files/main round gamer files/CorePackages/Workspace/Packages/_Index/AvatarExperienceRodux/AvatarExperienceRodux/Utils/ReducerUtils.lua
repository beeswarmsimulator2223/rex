-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Utils.ReducerUtils
-- Decompile time: 2.12 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Constants = (require(Parent.AvatarExperienceCommon)).Constants
local FFlagAXCatalogMakeupSupport = (require(Parent.AvatarExperienceFlags)).FFlagAXCatalogMakeupSupport
local AssetTypeToAssetCategory = (require(script.Parent.Parent.Constants)).AssetTypeToAssetCategory

require(script.Parent.Parent.Types.BodyColors)
require(script.Parent.Parent.Types.OutfitTryOn)

local LOOK_TYPE = Constants.LOOK_TYPE

return {
    filterTryOns = function(a1, a2) -- Line: 42; upvalues: AssetTypeToAssetCategory (val)
        local v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil
        local v6 = nil
        local v7 = a2

        for i, j in a1, v5, v6 do
            v2 = AssetTypeToAssetCategory[v7.itemSubType]
            v1 = not v2 or AssetTypeToAssetCategory[j.itemSubType] ~= v2

            if j.itemSubType == v7.itemSubType or not v1 then
                v4 = j
            else
                v3[i] = j
            end
        end

        return v3, v4
    end,
    convertDefaultBodyColorRanges = function(a1) -- Line: 62; types: a1: table
        local v1 = {}

        for i, j in a1 do
            table.insert(
                v1,
                {rangeId = j[1]:ToHex(), range = j}
            )
        end

        return v1
    end,
    generateTryOnItemIdKey = function(a1, a2, a3)
        -- Line: 76
        -- upvalues: LOOK_TYPE (val), FFlagAXCatalogMakeupSupport (val)
        -- types: a1: string
        if a3 == nil then
            return a1
        end

        if a3 == LOOK_TYPE.Avatar then
            return (tostring(a1)) .. "-" .. a2
        end

        if FFlagAXCatalogMakeupSupport and a3 == LOOK_TYPE.Makeup then
            return (tostring(a1)) .. "-" .. a2
        end

        return a1
    end,
    generateRecommendedItemsKey = function(a1, a2) -- Line: 89; types: a1: string?, a2: string?
        return (a2 or "") .. "-" .. (a1 or "")
    end,
}