-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.useInspectAvatarData
-- Decompile time: 17.64 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Promise = require(Parent.Promise)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local CatalogNetworking = require(Parent.CatalogNetworking)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useLocalUserId = RobloxAppHooks.useLocalUserId
local Enums = require(ProfilePlatform.Common.Enums)
local myRoduxNetworkingImpl = require(ProfilePlatform.Networking.myRoduxNetworkingImpl)
local InspectAvatarUtils = require(script.Parent.InspectAvatarUtils)

require(ProfilePlatform.Common.Types)

local PurchaseDetailsStore = CatalogNetworking.PurchaseDetailsStore
local CollectibleProductIdStore = CatalogNetworking.CollectibleProductIdStore
local BundleOwnershipStore = CatalogNetworking.BundleOwnershipStore
local ItemDetailsStore = CatalogNetworking.ItemDetailsStore

local function useLookApiData(a1)
    -- Line: 42
    -- upvalues: useSignalState (val), PurchaseDetailsStore (val), React (val), Dash (val), Enums (val)
    -- upvalues: myRoduxNetworkingImpl (val)
    -- types: a1: table
    local v1 = useSignalState(PurchaseDetailsStore.getCache)
    local v2, u9 = React.useState({})
    local v3, u14 = React.useState(true)
    local v4 = {a1}

    React.useEffect(
        function()
            -- Line: 47
            -- upvalues: a1 (val), u14 (val), Dash (upval), Enums (upval), u9 (val), PurchaseDetailsStore (upval)
            -- upvalues: myRoduxNetworkingImpl (upval)
            if #a1 == 0 then
                u14(false)
                return
            end

            local v1 = Dash.collectArray(
                a1,
                function(a1, a2) -- Line: 52; upvalues: Enums (upval)
                    if a2.itemType == Enums.ItemTypes.Bundle then
                        return nil
                    end

                    local v1 = {}
                    local assetId_2 = tonumber(a2.assetId) or a2.assetId
                    v1.id = assetId_2

                    return v1
                end
            )

            if #v1 == 0 then
                u14(false)
                return
            end

            u14(true)
            u9({})

            ;((PurchaseDetailsStore.fetchAll(myRoduxNetworkingImpl, v1)):andThen(
                function(a1) -- Line: 66; upvalues: Dash (upval), u9 (upval)
                    if a1 and a1.look and a1.look.items then
                        local v1 = Dash.map(
                            a1.look.items,
                            function(a1) -- Line: 68
                                return (tostring(a1.id))
                            end
                        )
                        u9(v1)
                    end
                end,
                function(a1) -- Line: 73
                    warn("[useInspectAvatarData] Failed to fetch purchase details:", (tostring(a1)))
                end
            )):finally(function() -- Line: 76; upvalues: u14 (upval)
                u14(false)
            end)
        end,
        v4
    )

    return {responseIds = v2, cache = v1, isLoading = v3}
end

local function useCatalogEnrichment(a1, a2)
    -- Line: 92
    -- upvalues: useSignalState (val), ItemDetailsStore (val), React (val), CollectibleProductIdStore (val)
    -- upvalues: BundleOwnershipStore (val), Enums (val), myRoduxNetworkingImpl (val), Promise (val)
    -- types: a1: table, a2: table
    local u5 = useSignalState(ItemDetailsStore.getCache)
    local v1, u10 = React.useState(true)
    local v2 = useSignalState(CollectibleProductIdStore.getCache)
    local v3 = useSignalState(BundleOwnershipStore.getCache)
    local useEffect = React.useEffect
    local v4 = {a1.responseIds, a1.isLoading, a2}

    useEffect(
        function()
            -- Line: 100
            -- upvalues: a1 (val), a2 (val), u10 (val), Enums (upval), ItemDetailsStore (upval)
            -- upvalues: myRoduxNetworkingImpl (upval), Promise (upval), BundleOwnershipStore (upval)
            local v1, v2, v3

            if a1.isLoading then
                return
            end

            if #a2 == 0 then
                u10(false)
                return
            end

            local v4 = {}
            local v5 = {}

            for i, j in a2 do
                v2 = tostring(j.assetId)
                v4[v2] = j.itemType or "Asset"

                if j.itemType == Enums.ItemTypes.Bundle then
                    v2 = tonumber(j.assetId)

                    if v2 then
                        table.insert(v5, v2)
                    end
                end
            end

            local v6 = {}
            local v7 = {}

            for k, n in a1.responseIds do
                v3 = tonumber(n)

                if v3 and not v7[n] then
                    v7[n] = true
                    table.insert(
                        v6,
                        {id = v3, itemType = v4[n] or "Bundle"}
                    )
                end
            end

            for m, i5 in a2 do
                v3 = tostring(i5.assetId)
                v1 = tonumber(i5.assetId)

                if v1 and not v7[v3] then
                    v7[v3] = true
                    table.insert(
                        v6,
                        {id = v1, itemType = i5.itemType or "Asset"}
                    )
                end
            end

            if #v6 == 0 and #v5 == 0 then
                u10(false)
                return
            end

            u10(true)

            local v8 = if not (#v6 > 0) then
                Promise.resolve()
            else
                ItemDetailsStore.fetchAndCache(myRoduxNetworkingImpl, v6)
            local v9 = if not (#v5 > 0) then
                Promise.resolve()
            else
                (BundleOwnershipStore.fetchAndCache(myRoduxNetworkingImpl, v5)):catch(function(a1) -- Line: 159
                    warn("[useInspectAvatarData] Failed to fetch bundle ownership:", (tostring(a1)))
                end)

            ;((Promise.all({v8, v9})):andThen(function() -- Line: 165; upvalues: u10 (upval)
                u10(false)
            end)):catch(function(a1) -- Line: 168; upvalues: u10 (upval)
                warn("[useInspectAvatarData] Failed to fetch catalog details:", (tostring(a1)))
                u10(false)
            end)
        end,
        v4
    )

    local useEffect_2 = React.useEffect
    v4 = {u5, a2, a1.responseIds}

    useEffect_2(
        function()
            -- Line: 175
            -- upvalues: a2 (val), u5 (val), Enums (upval), a1 (val), CollectibleProductIdStore (upval)
            -- upvalues: myRoduxNetworkingImpl (upval)
            local collectibleItemId, collectibleItemId_2, v1, v2, v3
            local v4 = {}
            local v5 = {}
            local v6 = nil
            local v7 = nil

            for i, j in a2, v6, v7 do
                v2 = u5[tostring(j.assetId)]

                if v2 and v2.collectibleItemId then
                    collectibleItemId_2 = v2.collectibleItemId

                    if not v5[collectibleItemId_2] then
                        v3 = false

                        if j.itemType == Enums.ItemTypes.Bundle then
                            v3 = not v2.isOffSale
                        end

                        v1 = v2.hasResellers == true

                        if v3 or v1 then
                            v5[collectibleItemId_2] = true
                            table.insert(v4, collectibleItemId_2)
                        end
                    end
                end
            end

            for k, n in a1.responseIds do
                v2 = u5[n]

                if v2 and v2.collectibleItemId then
                    collectibleItemId = v2.collectibleItemId

                    if not v5[collectibleItemId] and v2.hasResellers == true then
                        v5[collectibleItemId] = true
                        table.insert(v4, collectibleItemId)
                    end
                end
            end

            if #v4 == 0 then
                return
            end

            ;(CollectibleProductIdStore.fetchAndCache(myRoduxNetworkingImpl, v4)):catch(function(a1) -- Line: 213
                warn("[useInspectAvatarData] Failed to fetch collectible product IDs:", (tostring(a1)))
            end)
        end,
        v4
    )

    return {catalogDetails = u5, isCatalogLoading = v1, ownershipCache = v3, collectibleCache = v2}
end

return function(a1)
    -- Line: 229
    -- upvalues: useLocalUserId (val), useLookApiData (val), useCatalogEnrichment (val), React (val)
    -- upvalues: InspectAvatarUtils (val)
    -- types: a1: table
    local v1 = useLocalUserId()
    local u5 = useLookApiData(a1)
    local u9 = useCatalogEnrichment(u5, a1)
    local useMemo = React.useMemo
    local v2 = {
        u5.responseIds,
        u5.cache,
        a1,
        u9.catalogDetails,
        u9.collectibleCache,
        u9.ownershipCache,
    }
    local u20 = useMemo(
        function() -- Line: 235; upvalues: a1 (val), InspectAvatarUtils (upval), u5 (val), u9 (val)
            local productId, resaleProductId, resaleProductId_2, v1, v2, v3, v4

            if #a1 == 0 then
                return {}
            end

            local v5 = {}

            for i, j in a1 do
                v5[(tostring(j.assetId))] = true
            end

            local v6 = InspectAvatarUtils.collectBundleComponentIds(u5.responseIds, u5.cache)
            local v7 = {}
            local v8 = {}
            local v9 = nil
            local v10 = nil

            for k, n in u5.responseIds, v9, v10 do
                v4 = u5.cache[n]

                if v4 then
                    v8[n] = true

                    if v4.assetsInBundle or not v6[n] then
                        v1 = u9.catalogDetails[n]

                        if v1 then
                            resaleProductId_2 = nil

                            if v1.collectibleItemId then
                                v2 = u9.collectibleCache[v1.collectibleItemId]
                                resaleProductId_2 = if not v2 then nil else v2.resaleProductId
                            end

                            table.insert(v7, (InspectAvatarUtils.buildItemData(v1, v4, v5, nil, nil, resaleProductId_2)))
                        end
                    end
                end
            end

            v9 = nil
            v10 = nil

            for m, i5 in a1, v9, v10 do
                v4 = tostring(i5.assetId)

                if not v8[v4] and not v6[v4] then
                    v1 = u9.catalogDetails[v4]

                    if v1 then
                        productId = nil
                        resaleProductId = nil

                        if v1.collectibleItemId then
                            v3 = u9.collectibleCache[v1.collectibleItemId]

                            if v3 then
                                productId = v3.productId
                                resaleProductId = v3.resaleProductId
                            end
                        end

                        v3 = u9.ownershipCache[v4]
                        table.insert(v7, (InspectAvatarUtils.buildItemData(v1, nil, v5, productId, v3, resaleProductId)))
                    end
                end
            end

            return InspectAvatarUtils.sortDisplayItems(v7)
        end,
        v2
    )
    local v3 = {u20}
    v2 = {
        displayItems = u20,
        ownedAssetIds = React.useMemo(
            function() -- Line: 316; upvalues: u20 (val), InspectAvatarUtils (upval)
                local v1, v2
                local v3 = {}
                local v4 = {}
                local v5 = nil
                local v6 = nil

                for i, j in u20, v5, v6 do
                    if j.isOwned then
                        v1 = #j.bundleAssetIds

                        if not (v1 > 0) then
                            v1 = tonumber(j.id)
                            v2 = if not j.itemSubType then nil else tonumber(j.itemSubType)

                            if v1 then
                                if not v2 then
                                    if not v4[v1] then
                                        v4[v1] = true
                                        table.insert(v3, v1)
                                    end
                                elseif InspectAvatarUtils.isWearableAssetType(v2) and not v4[v1] then
                                    v4[v1] = true
                                    table.insert(v3, v1)
                                end
                            end
                        else
                            for k, n in j.bundleAssetIds do
                                if not v4[n] then
                                    v4[n] = true
                                    table.insert(v3, n)
                                end
                            end
                        end
                    end
                end

                return v3
            end,
            v3
        ),
        localUserId = v1,
    }
    local isLoading = u5.isLoading or u9.isCatalogLoading
    v2.isLoading = isLoading

    return v2
end