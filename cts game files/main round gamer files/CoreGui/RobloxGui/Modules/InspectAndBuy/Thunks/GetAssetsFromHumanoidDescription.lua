-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetAssetsFromHumanoidDescription
-- Decompile time: 4.80 ms

local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local GetProductInfo = require(Parent.Thunks.GetProductInfo)
local GetVersionInfo = require(Parent.Thunks.GetVersionInfo)
local AssetInfo = require(Parent.Models.AssetInfo)
local SetAssets = require(Parent.Actions.SetAssets)
local SetEquippedAssets = require(Parent.Actions.SetEquippedAssets)
local Constants = require(Parent.Constants)
local GetAssetBundles = require(Parent.Thunks.GetAssetBundles)
local BatchGetAssets = require(Parent.Thunks.BatchGetAssets)
local FFlagAXEnableRegionalFilteringofAssets = require(Parent.Flags.FFlagAXEnableRegionalFilteringofAssets)
local u41 = {}

local function getAssetIds(a1) -- Line: 18; upvalues: Constants (val), AssetInfo (val)
    local v1 = {}
    local v2 = a1

    for k, v in pairs(Constants.AssetTypeIdStringToHumanoidDescriptionProp) do
        if Constants.AssetTypeIdToAccessoryTypeEnum[k] == nil then
            for k2, i in pairs(string.split(v2[v] or "")) do
                if tonumber(i) and i ~= "0" then
                    table.insert(v1, (AssetInfo.fromHumanoidDescription(i)))
                end
            end
        end
    end

    for k3, j in pairs((v2:GetAccessories(true))) do
        v1[#v1 + 1] = (AssetInfo.fromHumanoidDescription(j.AssetId))
    end

    for k4, k5 in pairs((v2:GetEmotes())) do
        for k6, n in pairs(k5) do
            v1[#v1 + 1] = (AssetInfo.fromHumanoidDescription(n))
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 52
    -- upvalues: Thunk (val), u41 (val), getAssetIds (val), FFlagAXEnableRegionalFilteringofAssets (val)
    -- upvalues: BatchGetAssets (val), GetProductInfo (val), GetAssetBundles (val), GetVersionInfo (val)
    -- upvalues: SetAssets (val), SetEquippedAssets (val)
    return Thunk.new(
        script.Name,
        u41,
        function(a1_2, a2_2)
            -- Line: 53
            -- upvalues: getAssetIds (upval), a1 (val), a2 (val), FFlagAXEnableRegionalFilteringofAssets (upval)
            -- upvalues: BatchGetAssets (upval), GetProductInfo (upval), GetAssetBundles (upval), GetVersionInfo (upval)
            -- upvalues: SetAssets (upval), SetEquippedAssets (upval)
            local v1 = getAssetIds(a1)

            if a2 then
                a1_2:dispatch((SetEquippedAssets(v1)))
                return
            end

            if FFlagAXEnableRegionalFilteringofAssets then
                a1_2:dispatch((BatchGetAssets(v1)))
                return
            end

            for i, v in ipairs(v1) do
                coroutine.wrap(function()
                    -- Line: 61
                    -- upvalues: a1_2 (val), GetProductInfo (upval), v (val), GetAssetBundles (upval)
                    -- upvalues: GetVersionInfo (upval)
                    a1_2:dispatch((GetProductInfo(v.assetId)))

                    if v.parentBundleId == nil then
                        a1_2:dispatch((GetAssetBundles(v.assetId)))
                    end

                    a1_2:dispatch((GetVersionInfo(v.assetId)))
                end)()
            end

            a1_2:dispatch((SetAssets(v1)))
        end
    )
end