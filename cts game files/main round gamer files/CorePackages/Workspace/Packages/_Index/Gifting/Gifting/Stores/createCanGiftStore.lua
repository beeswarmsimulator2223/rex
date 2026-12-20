-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Stores.createCanGiftStore
-- Decompile time: 6.92 ms

local HttpService = game:GetService("HttpService")
local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local DataHydration = require(Parent.DataHydration)
local Promise = require(Parent.Promise)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver

require(Gifting.Models.CanGiftResponseModel)
require(Gifting.Models.FindRecipientsResponseModel)

local GiftModelUtils = require(Gifting.Models.GiftModelUtils)
local postCanGift = require(Gifting.WebApi.postCanGift)
local postFindRecipients = require(Gifting.WebApi.postFindRecipients)
local itemGiftabilityCacheKey = require(Gifting.Stores.itemGiftabilityCacheKey)

require(Gifting.Types)

local DataStatus = DataHydration.DataStatus
local buildItemGiftabilityKey = itemGiftabilityCacheKey.buildItemGiftabilityKey
local parseItemGiftabilityKey = itemGiftabilityCacheKey.parseItemGiftabilityKey

local function buildRecipientsKey(a1)
    -- Line: 80
    -- upvalues: buildItemGiftabilityKey (val), HttpService (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1.items do
        table.insert(v1, (buildItemGiftabilityKey(j)))
    end

    local v2 = {}
    local v3 = a1.searchTerm or ""
    v2[1] = v1
    v2[2] = v3
    v2[3] = a1.cursor or ""

    return HttpService:JSONEncode(v2)
end

return function(a1)
    -- Line: 89
    -- upvalues: postCanGift (val), postFindRecipients (val), createDataCache (val), createDataResolver (val)
    -- upvalues: parseItemGiftabilityKey (val), buildItemGiftabilityKey (val), DataStatus (val), Promise (val)
    -- upvalues: GiftModelUtils (val), buildRecipientsKey (val)
    -- types: a1: table?
    local postCanGift_2 = if not a1 then
        postCanGift
    else
        if not a1.postCanGift then postCanGift else a1.postCanGift
    local postFindRecipients_2 = if not a1 then
        postFindRecipients
    else
        if not a1.postFindRecipients then postFindRecipients else a1.postFindRecipients
    local network = if not a1 then nil else a1.network
    local u15 = createDataCache(45)
    local u18 = createDataCache(45)
    local u27 = createDataResolver({
        replaceItems = true,
        requestBatchSize = 20,
        queueProcessDelaySec = 0,
        cache = u18,
        fetchFn = function(a1)
            -- Line: 105
            -- upvalues: parseItemGiftabilityKey (upval), postCanGift_2 (val), network (val), u15 (val)
            -- upvalues: buildItemGiftabilityKey (upval), DataStatus (upval), Promise (upval)
            -- types: a1: table
            local v1
            local v2 = {}

            for i in a1 do
                v1 = parseItemGiftabilityKey(i)

                if v1 ~= nil then
                    table.insert(v2, v1)
                end
            end

            return ((postCanGift_2(
                {items = v2},
                network
            )):andThen(function(a1) -- Line: 117; upvalues: u15 (upval), buildItemGiftabilityKey (upval)
                u15.replaceItem(
                    "sender",
                    {eligibility = a1.eligibility, requiredActions = a1.requiredActions}
                )

                local v1 = {}

                for i, j in a1.items do
                    v1[buildItemGiftabilityKey(j.item)] = j
                end

                return v1
            end)):catch(function(a1) -- Line: 129; upvalues: u15 (upval), DataStatus (upval), Promise (upval)
                if (u15.getItem("sender").status(false)) ~= DataStatus.Ready then
                    u15.markItemsAsFailed({"sender"})
                end

                return Promise.reject(a1)
            end)
        end,
    })

    local function isValidItem(a1) -- Line: 139; upvalues: GiftModelUtils (upval)
        local v1 = false

        if a1 ~= nil then
            v1 = GiftModelUtils.nonEmptyString(a1.itemId)
        end

        return v1
    end

    local function invalidItemResult() -- Line: 144; upvalues: u18 (val)
        local invalid = u18.getItem("invalid")
        u18.markItemsAsFailed({"invalid"})

        return invalid
    end

    local u30 = {}
    local u40 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(45, 0),
        fetchFn = function(a1) -- Line: 158; upvalues: u30 (ref), postFindRecipients_2 (val), network (val); types: a1: string
            local v1 = u30[a1]
            return postFindRecipients_2(
                {
                    limit = 25,
                    items = v1.items,
                    searchTerm = if v1.searchTerm == "" then nil else v1.searchTerm,
                    cursor = v1.cursor,
                },
                network
            )
        end,
    })

    local function recipientsKeyFor(a1)
        -- Line: 169
        -- upvalues: buildRecipientsKey (upval), u30 (ref)
        -- types: a1: table
        local v1 = buildRecipientsKey(a1)
        u30[v1] = a1

        return v1
    end

    return {
        getSenderEligibility = function() -- Line: 176; upvalues: u15 (val)
            return (u15.getItem("sender"))
        end,
        getAndFetchItemGiftability = function(a1)
            -- Line: 180
            -- upvalues: GiftModelUtils (upval), u18 (val), u27 (val), buildItemGiftabilityKey (upval)
            local v1 = false

            if a1 ~= nil then
                v1 = GiftModelUtils.nonEmptyString(a1.itemId)
            end

            if v1 then
                return (u27.getAndFetchItem(buildItemGiftabilityKey(a1)))
            end

            local invalid = u18.getItem("invalid")
            u18.markItemsAsFailed({"invalid"})

            return invalid
        end,
        getAndFetchItemGiftabilities = function(a1)
            -- Line: 187
            -- upvalues: GiftModelUtils (upval), buildItemGiftabilityKey (upval), u27 (val), u18 (val)
            -- types: a1: table
            local v1
            local v2 = {}
            local v3 = false
            local v4 = nil
            local v5 = nil

            for i, j in a1, v4, v5 do
                v1 = false

                if j ~= nil then
                    v1 = GiftModelUtils.nonEmptyString(j.itemId)
                end

                if not v1 then
                    v3 = true
                else
                    table.insert(v2, (buildItemGiftabilityKey(j)))
                end
            end

            local v6 = u27.getAndFetchItems(v2)

            if v3 then
                local invalid = u18.getItem("invalid")
                u18.markItemsAsFailed({"invalid"})

                v6.invalid = invalid
            end

            return v6
        end,
        getAndFetchRecipients = function(a1) -- Line: 204; upvalues: u40 (val), buildRecipientsKey (upval), u30 (ref); types: a1: table
            local getAndFetchItem = u40.getAndFetchItem
            local v1 = buildRecipientsKey(a1)
            u30[v1] = a1

            return (getAndFetchItem(v1))
        end,
        clear = function() -- Line: 208; upvalues: u15 (val), u27 (val), u30 (ref), u40 (val)
            u15.clear()
            u27.clear()

            u30 = {}
            u40.clear()
        end,
        dispose = function() -- Line: 214; upvalues: u15 (val), u27 (val), u30 (ref), u40 (val)
            u15.dispose()
            u27.dispose()

            u30 = {}
            u40.dispose()
        end,
    }
end