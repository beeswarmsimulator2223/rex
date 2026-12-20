-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.GetAvatarPreview
-- Decompile time: 10.67 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Network = require(Parent.Services.Network)
local SendCounter = require(Parent.Thunks.SendCounter)
local Constants = require(Parent.Constants)
local SetAvatarPreviewDetails = require(Parent.Actions.SetAvatarPreviewDetails)
local AssetInfo = require(Parent.Models.AssetInfo)
local BundleInfo = require(Parent.Models.BundleInfo)
local SetAssets = require(Parent.Actions.SetAssets)
local SetBundles = require(Parent.Actions.SetBundles)
local AvatarExperienceInspectAndBuy = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)
local AvatarExperienceFlags = require(CorePackages.Workspace.Packages.AvatarExperienceFlags)
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local GetItemDetails = require(Parent.Thunks.GetItemDetails)
local FFlagAXEnableBatchItemDetailsFetchV2 = AvatarExperienceFlags.FFlagAXEnableBatchItemDetailsFetchV2
local BatchItemDetailsPerformFetchKey = AvatarExperienceInspectAndBuy.Constants.BatchItemDetailsPerformFetchKey
local FFlagAXWrapInspectAndBuyThunksInTasks = require(Parent.Flags.FFlagAXWrapInspectAndBuyThunksInTasks)
local u76 = {Network}

return function(a1)
    -- Line: 33
    -- upvalues: Thunk (val), u76 (val), Network (val), PerformFetch (val), SetAvatarPreviewDetails (val)
    -- upvalues: FFlagAXEnableBatchItemDetailsFetchV2 (val), FFlagAXWrapInspectAndBuyThunksInTasks (val)
    -- upvalues: ItemTypeEnum (val), GetItemDetails (val), BatchItemDetailsPerformFetchKey (val), AssetInfo (val)
    -- upvalues: BundleInfo (val), SetAssets (val), SetBundles (val), SendCounter (val), Constants (val)
    return Thunk.new(
        script.Name,
        u76,
        function(a1_2, a2)
            -- Line: 34
            -- upvalues: Network (upval), a1 (val), PerformFetch (upval), SetAvatarPreviewDetails (upval)
            -- upvalues: FFlagAXEnableBatchItemDetailsFetchV2 (upval), FFlagAXWrapInspectAndBuyThunksInTasks (upval)
            -- upvalues: ItemTypeEnum (upval), GetItemDetails (upval), BatchItemDetailsPerformFetchKey (upval)
            -- upvalues: AssetInfo (upval), BundleInfo (upval), SetAssets (upval), SetBundles (upval)
            -- upvalues: SendCounter (upval), Constants (upval)
            local u3 = a2[Network]
            local u4 = {}

            if a1 then
                for i, j in a1 do
                    table.insert(
                        u4,
                        {id = j.assetId, meta = j.meta}
                    )
                end
            end

            return (PerformFetch.Single(
                "PreviewAvatar",
                function()
                    -- Line: 47
                    -- upvalues: u3 (val), u4 (val), a1_2 (val), SetAvatarPreviewDetails (upval)
                    -- upvalues: FFlagAXEnableBatchItemDetailsFetchV2 (upval)
                    -- upvalues: FFlagAXWrapInspectAndBuyThunksInTasks (upval), ItemTypeEnum (upval)
                    -- upvalues: GetItemDetails (upval), PerformFetch (upval), BatchItemDetailsPerformFetchKey (upval)
                    -- upvalues: AssetInfo (upval), BundleInfo (upval), SetAssets (upval), SetBundles (upval)
                    -- upvalues: SendCounter (upval), Constants (upval)
                    return (u3.getPreviewAvatar(u4)):andThen(
                        function(a1)
                            -- Line: 48
                            -- upvalues: a1_2 (upval), SetAvatarPreviewDetails (upval)
                            -- upvalues: FFlagAXEnableBatchItemDetailsFetchV2 (upval)
                            -- upvalues: FFlagAXWrapInspectAndBuyThunksInTasks (upval), ItemTypeEnum (upval)
                            -- upvalues: GetItemDetails (upval), PerformFetch (upval)
                            -- upvalues: BatchItemDetailsPerformFetchKey (upval), u3 (upval), AssetInfo (upval)
                            -- upvalues: BundleInfo (upval), SetAssets (upval), SetBundles (upval), SendCounter (upval)
                            -- upvalues: Constants (upval)
                            a1_2:dispatch((SetAvatarPreviewDetails(a1)))

                            if not FFlagAXEnableBatchItemDetailsFetchV2
                                and a1.look
                                and a1.look.items then
                                for i, j in a1.look.items do
                                    if FFlagAXWrapInspectAndBuyThunksInTasks then
                                        task.spawn(function()
                                            -- Line: 58
                                            -- upvalues: j (val), ItemTypeEnum (upval), a1_2 (upval)
                                            -- upvalues: GetItemDetails (upval)
                                            if j.itemType == ItemTypeEnum.Asset then
                                                a1_2:dispatch((GetItemDetails(j.id, Enum.AvatarItemType.Asset)))
                                                return
                                            end

                                            if j.itemType == ItemTypeEnum.Bundle then
                                                a1_2:dispatch((GetItemDetails(j.id, Enum.AvatarItemType.Bundle)))
                                            end
                                        end)
                                    elseif j.itemType == ItemTypeEnum.Asset then
                                        a1_2:dispatch((GetItemDetails(j.id, Enum.AvatarItemType.Asset)))
                                    elseif j.itemType == ItemTypeEnum.Bundle then
                                        a1_2:dispatch((GetItemDetails(j.id, Enum.AvatarItemType.Bundle)))
                                    end
                                end
                            end

                            if FFlagAXEnableBatchItemDetailsFetchV2 then
                                local v1
                                local u50 = {}

                                if a1.look and a1.look.items then
                                    local Value, v2
                                    v1 = nil
                                    local v3 = nil

                                    for k, n in a1.look.items, v1, v3 do
                                        v2 = {}
                                        Value = if n.itemType ~= ItemTypeEnum.Asset then
                                            Enum.AvatarItemType.Bundle.Value
                                        else
                                            Enum.AvatarItemType.Asset.Value
                                        v2.itemType = Value
                                        v2.id = tonumber(n.id) or 0

                                        table.insert(u50, v2)
                                    end
                                end

                                v1 = BatchItemDetailsPerformFetchKey
                                PerformFetch.Single(
                                    v1,
                                    function()
                                        -- Line: 91
                                        -- upvalues: u3 (upval), u50 (val)
                                        -- upvalues: FFlagAXWrapInspectAndBuyThunksInTasks (upval), ItemTypeEnum (upval)
                                        -- upvalues: AssetInfo (upval), BundleInfo (upval), a1_2 (upval)
                                        -- upvalues: SetAssets (upval), SetBundles (upval), SendCounter (upval)
                                        -- upvalues: Constants (upval)
                                        return (u3.getBatchItemDetailsV2(u50)):andThen(
                                            function(a1)
                                                -- Line: 94
                                                -- upvalues: FFlagAXWrapInspectAndBuyThunksInTasks (upval)
                                                -- upvalues: ItemTypeEnum (upval), AssetInfo (upval), BundleInfo (upval)
                                                -- upvalues: a1_2 (upval), SetAssets (upval), SetBundles (upval)
                                                if FFlagAXWrapInspectAndBuyThunksInTasks and a1 and a1.data then
                                                    task.spawn(function()
                                                        -- Line: 96
                                                        -- upvalues: a1 (val), ItemTypeEnum (upval), AssetInfo (upval)
                                                        -- upvalues: BundleInfo (upval), a1_2 (upval), SetAssets (upval)
                                                        -- upvalues: SetBundles (upval)
                                                        local v1 = {}
                                                        local v2 = {}

                                                        for i, j in a1.data do
                                                            if j.itemType == ItemTypeEnum.Asset then
                                                                table.insert(v1, (AssetInfo.fromGetItemDetailsV2(j)))
                                                            elseif j.itemType == ItemTypeEnum.Bundle then
                                                                table.insert(v2, (BundleInfo.fromGetItemDetailsV2(j)))
                                                            end
                                                        end

                                                        a1_2:dispatch((SetAssets(v1)))
                                                        a1_2:dispatch((SetBundles(v2)))
                                                    end)
                                                    return
                                                end

                                                if a1 and a1.data then
                                                    local v1 = {}
                                                    local v2 = {}

                                                    for i, j in a1.data do
                                                        if j.itemType == ItemTypeEnum.Asset then
                                                            table.insert(v1, (AssetInfo.fromGetItemDetailsV2(j)))
                                                        elseif j.itemType == ItemTypeEnum.Bundle then
                                                            table.insert(v2, (BundleInfo.fromGetItemDetailsV2(j)))
                                                        end
                                                    end

                                                    a1_2:dispatch((SetAssets(v1)))
                                                    a1_2:dispatch((SetBundles(v2)))
                                                end
                                            end,
                                            function(a1)
                                                -- Line: 126
                                                -- upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                                                a1_2:dispatch((SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestRejected)))
                                            end
                                        )
                                    end
                                )(a1_2)

                                a1_2:dispatch((SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestSucceeded)))
                            end
                        end,
                        function(a1) -- Line: 140; upvalues: a1_2 (upval), SendCounter (upval), Constants (upval)
                            a1_2:dispatch((SendCounter(Constants.Counters.GetAvatarPreview .. Constants.CounterSuffix.RequestRejected)))
                        end
                    )
                end
            )(a1_2)):catch(function(a1) -- Line: 145; upvalues: a1_2 (val), SendCounter (upval), Constants (upval)
                a1_2:dispatch((SendCounter(Constants.Counters.GetAvatarPreview .. Constants.CounterSuffix.RequestFailed)))
            end)
        end
    )
end