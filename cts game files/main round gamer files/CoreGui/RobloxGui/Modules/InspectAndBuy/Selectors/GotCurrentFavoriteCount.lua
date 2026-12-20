-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Selectors.GotCurrentFavoriteCount
-- Decompile time: 2.18 ms

local CorePackages = game:GetService("CorePackages")
local RetrievalStatus = require(CorePackages.Workspace.Packages.Http).Enum.RetrievalStatus
local Parent = script.Parent.Parent
local IsDetailsItemPartOfBundleAndOffsale = require(Parent.Selectors.IsDetailsItemPartOfBundleAndOffsale)
local UtilityFunctions = require(Parent.UtilityFunctions)
local createInspectAndBuyKeyMapper = require(Parent.createInspectAndBuyKeyMapper)
local getAssetFavoriteCount = createInspectAndBuyKeyMapper("getAssetFavoriteCount")
local getBundleFavoriteCount = createInspectAndBuyKeyMapper("getBundleFavoriteCount")

return function(a1)
    -- Line: 14
    -- upvalues: IsDetailsItemPartOfBundleAndOffsale (val), UtilityFunctions (val), getBundleFavoriteCount (val)
    -- upvalues: RetrievalStatus (val), getAssetFavoriteCount (val)
    local v1
    local assetId = a1.detailsInformation.assetId

    if not assetId then
        return false
    end

    local v2 = IsDetailsItemPartOfBundleAndOffsale(a1)

    if v2 == nil then
        return false
    end

    local v3 = a1.assets[assetId]

    if not v3 then
        return false
    end

    if v2 then
        v1 = getBundleFavoriteCount(a1.storeId, (UtilityFunctions.getBundleId(v3)))
        local v4 = true

        if a1.FetchingStatus[v1] ~= RetrievalStatus.Fetching then
            v4 = a1.FetchingStatus[v1] == RetrievalStatus.Done
        end

        return v4
    end

    local v5 = getAssetFavoriteCount(a1.storeId, assetId)
    v1 = true

    if a1.FetchingStatus[v5] ~= RetrievalStatus.Fetching then
        v1 = a1.FetchingStatus[v5] == RetrievalStatus.Done
    end

    return v1
end