-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetAssetsFromHumanoidDescriptionV2
-- Decompile time: 8.99 ms

local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local AssetInfo = require(Parent.Models.AssetInfo)
local SetEquippedAssets = require(Parent.Actions.SetEquippedAssets)
local Constants = require(Parent.Constants)
local GetAvatarPreview = require(Parent.Thunks.GetAvatarPreview)
local SendCounter = require(Parent.Thunks.SendCounter)
local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local AvatarExperienceFlags = require(CorePackages.Workspace.Packages.AvatarExperienceFlags)
local AvatarBackground = require(CorePackages.Workspace.Packages.DataHydration.AvatarBackground)
local FFlagAXInspectAndBuyMakeupSupport = AvatarExperienceFlags.FFlagAXInspectAndBuyMakeupSupport
local FFlagAXInspectAndBuyAvatarBackground = AvatarExperienceFlags.FFlagAXInspectAndBuyAvatarBackground
local FFlagAXInspectAndBuySpawnEffects = AvatarExperienceFlags.FFlagAXInspectAndBuySpawnEffects
local u48 = {}

local function getAssetIds(a1)
    -- Line: 24
    -- upvalues: Constants (val), AssetInfo (val), FFlagAXInspectAndBuyMakeupSupport (val)
    -- upvalues: FFlagAXInspectAndBuySpawnEffects (val)
    local Value, Value_2, v1, v2
    local v3 = {}
    local v4 = false
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in Constants.AssetTypeIdStringToHumanoidDescriptionProp, v5, v6 do
        if Constants.AssetTypeIdToAccessoryTypeEnum[i] == nil then
            v1 = v7[j] or ""
            v2 = true
            Value = Enum.AssetType.Head.Value

            if i ~= tostring(Value) then
                Value_2 = Enum.AssetType.DynamicHead.Value
                v2 = i == tostring(Value_2)
            end

            if not v4 then
                if v2 then
                    v4 = true
                end

                for k, n in string.split(v1) do
                    if tonumber(n) and n ~= "0" then
                        table.insert(v3, (AssetInfo.fromHumanoidDescription(n)))
                    end
                end
            elseif not v2 then
                if v2 then
                    v4 = true
                end

                for m, i5 in string.split(v1) do
                    if tonumber(i5) and i5 ~= "0" then
                        table.insert(v3, (AssetInfo.fromHumanoidDescription(i5)))
                    end
                end
            end
        end
    end

    for i6, i7 in (v7:GetAccessories(true)) do
        v3[#v3 + 1] = (AssetInfo.fromHumanoidDescriptionAccessory(i7))
    end

    v6 = v7:GetEmotes()
    local v8 = nil
    local v9 = nil

    for i8, i9 in v6, v8, v9 do
        for i10, i11 in i9 do
            v3[#v3 + 1] = (AssetInfo.fromHumanoidDescription(i11))
        end
    end

    if FFlagAXInspectAndBuyMakeupSupport then
        for i12, i13 in v7:GetChildren() do
            if i13:IsA("MakeupDescription") and 0 < i13.AssetId then
                v3[#v3 + 1] = (AssetInfo.fromHumanoidDescription(i13.AssetId))
            end
        end
    end

    if FFlagAXInspectAndBuySpawnEffects then
        for i14, i15 in v7:GetChildren() do
            if i15:IsA("AvatarEffectDescription") and 0 < i15.AssetId then
                v3[#v3 + 1] = (AssetInfo.fromHumanoidDescription(i15.AssetId))
            end
        end
    end

    return v3
end

local function withEquippedBackground(a1, a2, a3)
    -- Line: 91
    -- upvalues: Promise (val), AvatarBackground (val), AssetInfo (val), SendCounter (val), Constants (val)
    if a3 ~= nil and a3 ~= "" then
        return (((AvatarBackground.getAvatarBackgroundStore(false)).awaitAvatarBackground(a3)):andThen(function(a1)
            -- Line: 97
            -- upvalues: a2 (val), AssetInfo (upval)
            if not a1.assetId then
                return a2
            end

            local v1 = table.clone(a2)
            table.insert(v1, (AssetInfo.fromHumanoidDescription(a1.assetId)))

            return v1
        end)):catch(function() -- Line: 105; upvalues: a1 (val), SendCounter (upval), Constants (upval), a2 (val)
            a1:dispatch((SendCounter(Constants.Counters.GetAvatarBackground .. Constants.CounterSuffix.RequestFailed)))
            return a2
        end)
    end

    return Promise.resolve(a2)
end

local function dispatchPreviewWithEquippedBackground(a1, a2, a3)
    -- Line: 117
    -- upvalues: withEquippedBackground (val), GetAvatarPreview (val)
    (withEquippedBackground(a1, a2, a1:getState().playerId)):andThen(function(a1_2)
        -- Line: 118
        -- upvalues: a3 (val), a1 (val), GetAvatarPreview (upval)
        if a3 and not a3() then
            return
        end

        a1:dispatch((GetAvatarPreview(a1_2)))
    end)
end

return function(a1, a2, a3)
    -- Line: 131
    -- upvalues: Thunk (val), u48 (val), getAssetIds (val), FFlagAXInspectAndBuyAvatarBackground (val)
    -- upvalues: withEquippedBackground (val), GetAvatarPreview (val), SetEquippedAssets (val)
    return Thunk.new(
        script.Name,
        u48,
        function(a1_2, a2_2)
            -- Line: 132
            -- upvalues: getAssetIds (upval), a1 (val), a2 (val), FFlagAXInspectAndBuyAvatarBackground (upval), a3 (val)
            -- upvalues: withEquippedBackground (upval), GetAvatarPreview (upval), SetEquippedAssets (upval)
            local v1 = getAssetIds(a1)

            if a2 then
                a1_2:dispatch((SetEquippedAssets(v1)))
                return
            end

            if not FFlagAXInspectAndBuyAvatarBackground then
                a1_2:dispatch((GetAvatarPreview(v1)))
                return
            end

            local u7 = a3
            ;(withEquippedBackground(a1_2, v1, a1_2:getState().playerId)):andThen(function(a1)
                -- Line: 118
                -- upvalues: u7 (val), a1_2 (val), GetAvatarPreview (upval)
                if u7 and not u7() then
                    return
                end

                a1_2:dispatch((GetAvatarPreview(a1)))
            end)
        end
    )
end