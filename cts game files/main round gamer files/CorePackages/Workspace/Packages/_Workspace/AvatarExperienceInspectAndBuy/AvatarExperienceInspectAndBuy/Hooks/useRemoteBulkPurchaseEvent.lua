-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useRemoteBulkPurchaseEvent
-- Decompile time: 20.80 ms

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)

require(AvatarExperienceInspectAndBuy.Types)

local FIntBulkPurchaseRequestLimit = (require(Parent.SharedFlags)).FIntBulkPurchaseRequestLimit
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local bulkPurchaseUtils = require(AvatarExperienceInspectAndBuy.Utils.bulkPurchaseUtils)
local buildBulkPurchaseAnalyticsPayload = require(AvatarExperienceInspectAndBuy.Utils.buildBulkPurchaseAnalyticsPayload)
local tutils = require(Parent.tutils)
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local useItemSelectionStore = (require(AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext)).useItemSelectionStore

require(AvatarExperienceInspectAndBuy.Stores.createItemSelectionStore)

local function u56(a1) -- Line: 43
    return {assets = a1.assets, bundles = a1.bundles}
end

local function u57(a1) -- Line: 50
    return a1.collectibleResellableInstances
end

return function(a1, a2)
    -- Line: 54
    -- upvalues: useSelector (val), u56 (val), tutils (val), u57 (val), useItemSelectionStore (val)
    -- upvalues: useSignalState (val), React (val), bulkPurchaseUtils (val), RobloxReplicatedStorage (val)
    -- upvalues: ItemTypeEnum (val), buildBulkPurchaseAnalyticsPayload (val), FIntBulkPurchaseRequestLimit (val)
    -- types: a1: table?
    local u6 = useSelector(u56, tutils.deepEqual)
    local u11 = useSelector(u57, tutils.deepEqual)
    local u16 = useSignalState(useItemSelectionStore().getItemDataMap)
    local v1 = {a1, u6, u16}
    local u24 = React.useMemo(
        function() -- Line: 61; upvalues: bulkPurchaseUtils (upval), a1 (val), u6 (val), u16 (val)
            return bulkPurchaseUtils.getBulkPurchaseEligibleItems(a1, u6, u16)
        end,
        v1
    )
    local useCallback = React.useCallback
    local v2 = {u24, u16, u6, u11, a2.reportPurchaseAttemptUnifiedEvent}
    local v3 = {u24}

    return (useCallback(
        function()
            -- Line: 67
            -- upvalues: RobloxReplicatedStorage (upval), u24 (val), ItemTypeEnum (upval), u16 (val)
            -- upvalues: buildBulkPurchaseAnalyticsPayload (upval), u6 (val), u11 (val), a2 (val)
            coroutine.wrap(function()
                -- Line: 68
                -- upvalues: RobloxReplicatedStorage (upval), u24 (upval), ItemTypeEnum (upval), u16 (upval)
                -- upvalues: buildBulkPurchaseAnalyticsPayload (upval), u6 (upval), u11 (upval), a2 (upval)
                local Asset, v1, v2, v3
                ;(RobloxReplicatedStorage:WaitForChild("ServerSideBulkPurchaseEvent", (1 / 0))):FireServer(u24.requestedItems)

                local v4 = nil
                local v5 = nil

                for i, j in u24.requestedItems, v4, v5 do
                    Asset = if j.itemType ~= Enum.AvatarItemType.Asset.Value then
                        ItemTypeEnum.Bundle
                    else
                        ItemTypeEnum.Asset
                    v1 = tostring(j.id)
                    v2 = u16 and u16[v1]
                    v3 = buildBulkPurchaseAnalyticsPayload({
                        itemId = v1,
                        itemType = Asset,
                        assetsMap = u6.assets,
                        bundlesMap = u6.bundles,
                        collectibleResellableInstances = u11,
                        storedData = v2,
                    })

                    if v3 then
                        a2.reportPurchaseAttemptUnifiedEvent(Asset, v1, v3)
                    end
                end
            end)()
        end,
        v2
    )),
        (React.useMemo(
            function() -- Line: 106; upvalues: u24 (val), FIntBulkPurchaseRequestLimit (upval)
                if not u24.requestedItems then
                    return false
                end

                if #u24.requestedItems <= FIntBulkPurchaseRequestLimit then
                    return #u24.requestedItems > 0
                end

                return false
            end,
            v3
        )), u24.totalPrice or 0
end