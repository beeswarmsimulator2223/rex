-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.HandlePurchaseItemsSuccess
-- Decompile time: 16.86 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local CatalogNetworking = require(Parent.CatalogNetworking)
local PurchaseDetailsStore = CatalogNetworking.PurchaseDetailsStore
local BundleOwnershipStore = CatalogNetworking.BundleOwnershipStore

require(ProfilePlatform.Contexts.ProfileWrapperContext)

local MarketplaceUnifiedAction = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedAction
local Enums = require(ProfilePlatform.Common.Enums)
local sendProfilePurchaseEvents = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase)
local FFlagProfileUnifiedPurchaseLogging = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)

local function buildEquippableAssets(a1, a2, a3) -- Line: 75; types: a1: table, a2: table, a3: table
    local u3 = {}
    local u4 = {}

    local function append(a1) -- Line: 83; upvalues: u4 (val), a3 (val), u3 (val); types: a1: table
        local v1

        for i, j in a1 do
            if not u4[j] then
                v1 = a3[j]

                if v1 then
                    u4[j] = true
                    table.insert(
                        u3,
                        {assetTypeId = tostring(v1), assetId = tostring(j)}
                    )
                end
            end
        end
    end

    append(a1)
    append(a2)

    return u3
end

local function parseLineItems(a1) -- Line: 106; types: a1: table
    local v1 = {}
    local v2 = {}
    local v3 = 0

    for i, j in a1 do
        if j.status ~= "SUCCEEDED" then
            v3 = v3 + 1
        elseif j.bundleId then
            table.insert(v2, (tostring(j.bundleId)))
            table.insert(v1, (tostring(j.bundleId)))
        elseif j.assetId then
            table.insert(v1, (tostring(j.assetId)))
        end
    end

    return v1, v2, v3
end

local function buildPurchasedItems(a1, a2) -- Line: 130; upvalues: Enums (val); types: a1: table, a2: table?
    local Bundle, v1, v2
    local v3 = {}

    if a2 then
        for i, j in a2 do
            if j.itemSubType then
                v3[j.itemId] = j.itemSubType
            end
        end
    end

    local v4 = {}
    local v5 = nil
    local v6 = nil

    for k, n in a1, v5, v6 do
        if n.status == "SUCCEEDED" then
            v2 = if n.bundleId then
                tostring(n.bundleId)
            else
                if not n.assetId then nil else tostring(n.assetId)

            if v2 then
                v1 = {itemId = v2}
                Bundle = if not n.bundleId then
                    Enums.ItemTypes.Asset
                else
                    Enums.ItemTypes.Bundle
                v1.itemType = Bundle
                v1.itemSubType = v3[v2]
                v1.priceInRobux = n.agreedPriceRobux

                table.insert(v4, v1)
            end
        end
    end

    return v4
end

return function(a1)
    -- Line: 170
    -- upvalues: parseLineItems (val), FFlagProfileUnifiedPurchaseLogging (val), sendProfilePurchaseEvents (val)
    -- upvalues: MarketplaceUnifiedAction (val), buildPurchasedItems (val), PurchaseDetailsStore (val)
    -- upvalues: BundleOwnershipStore (val), buildEquippableAssets (val)
    -- upvalues: FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase (val), SetCurrentToastMessage (val)
    -- types: a1: table
    local v1
    local result = a1.result and a1.result.responseBody
    local fulfillmentGroups = result and result.fulfillmentGroups
    local lineItems = fulfillmentGroups and fulfillmentGroups[1] and fulfillmentGroups[1].lineItems
        or {}
    local v2, v3, v4 = parseLineItems(lineItems)

    if FFlagProfileUnifiedPurchaseLogging then
        sendProfilePurchaseEvents(MarketplaceUnifiedAction.PURCHASE_SUCCESS, buildPurchasedItems(lineItems, a1.purchasedItems), a1.profileWrapperContext.profileType)
    end

    PurchaseDetailsStore.markItemsOwned(v2)

    if #v3 > 0 then
        BundleOwnershipStore.markOwned(v3)
    end

    if a1.isWearAfterPurchaseChecked and a1.profileWrapperContext.postPurchase then
        v1 = buildEquippableAssets(
            a1.purchasedWearIds or {},
            a1.ownedAssetIds or {},
            a1.wearTypeMap or {}
        )

        if #v1 > 0 then
            if a1.avatarSaveContext and a1.avatarSaveContext.autoSaveNextNewSaveData then
                a1.avatarSaveContext.autoSaveNextNewSaveData()
            end

            a1.profileWrapperContext.postPurchase.wearAfterPurchase(v1)
        end
    end

    if FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase and #v2 > 0 then
        local postPurchase = a1.profileWrapperContext.postPurchase

        if postPurchase and postPurchase.refreshRobuxBalance then
            postPurchase.refreshRobuxBalance()
        end
    end

    if v4 ~= 0 then
        v1 = {
            isLocalized = true,
            toastType = "PurchaseMessage",
            toastMessage = a1.localized.purchasePartialFailure,
        }
    else
        v1 = {isLocalized = true, toastType = "PurchaseMessage"}
        local purchaseSuccessSingular = if #v2 ~= 1 then
            a1.localized.purchaseSuccessPlural
        else
            a1.localized.purchaseSuccessSingular
        v1.toastMessage = purchaseSuccessSingular
    end

    a1.dispatch(SetCurrentToastMessage(v1))
end