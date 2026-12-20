-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useOffersCartPricingCalculationsForCartItems
-- Decompile time: 14.78 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local mutedError = require(Parent.Loggers).mutedError
local tutils = require(Parent.tutils)
local SignalsReact = require(Parent.SignalsReact)
local ToastRodux = require(Parent.ToastRodux)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local postCartPricingForOffers = require(AvatarExperienceCatalog.Api.PostCartPricingForOffers.postCartPricingForOffers)
local useAXCatalogStoreContext = require(AvatarExperienceCatalog.Context.useAXCatalogStoreContext)
local decodeLuauUnicodeEscapes = require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.decodeLuauUnicodeEscapes)
local ToastType = ToastRodux.Enums.ToastType
local DiscountTypeEnum = AvatarExperienceCommon.Enums.DiscountTypeEnum
local useSignalState = SignalsReact.useSignalState
local useNetworking = AvatarExperienceCommon.Hooks.useNetworking
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local Constants = AvatarExperienceCommon.Constants
local u68 = game:DefineFastFlag("AXDoNotPass356FetchCartPricing", false)

local function buildItemsForOffersCartPricingRequest(a1) -- Line: 40; upvalues: u68 (val), Constants (val)
    local v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v3 = true

        if j.selectedTimedOptionDays ~= nil then
            v3 = j.selectedTimedOptionDays == 0
        end

        if not u68 or j.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
            v1 = {
                collectibleItemId = j.collectibleItemId,
                collectibleProductId = j.collectibleProductId,
            }
            v2 = true

            if j.selectedTimedOptionDays ~= nil then
                v2 = j.selectedTimedOptionDays == 0
            end

            v1.isPermanent = v2
            v1.rentalDays = if v3 then nil else j.selectedTimedOptionDays

            table.insert(v4, v1)
        end
    end

    return v4
end

local function getOffersAvailableMap(a1) -- Line: 59; upvalues: decodeLuauUnicodeEscapes (val)
    local v1 = {}

    if a1 ~= nil then
        for i, j in a1 do
            v1[j.offerId] = j

            if j.localizedDescription then
                j.localizedDescription = decodeLuauUnicodeEscapes(j.localizedDescription)
            end
        end
    end

    return v1
end

local function calculateTotalDiscountFromSelectedOffers(a1, a2) -- Line: 72
    local discountInformation
    local v1 = {}

    for i, j in a2 do
        if j.selected then
            v1[j.offerId] = true
        end
    end

    local v2 = 0
    local v3 = nil
    local v4 = nil

    for k, n in a1, v3, v4 do
        discountInformation = n.discountInformation

        if discountInformation ~= nil and discountInformation.discounts ~= nil then
            for m, i5 in discountInformation.discounts do
                if v1[i5.discountCampaign] then
                    v2 = v2 + i5.robuxDiscountAmount
                end
            end
        end
    end

    return v2
end

local function getDiscountedItemsFromItemsData(a1, a2) -- Line: 95
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        v1 = {}

        if j.discountInformation and j.discountInformation.discounts then
            for k, n in j.discountInformation.discounts do
                if v5[n.discountCampaign] and v5[n.discountCampaign].selected then
                    table.insert(v1, n.discountCampaign)
                end
            end
        end

        v2[j.collectibleItemId] = {
            collectibleItemId = j.collectibleItemId,
            priceInRobux = j.priceInRobux,
            discountInformation = j.discountInformation,
            offerIdsApplied = v1,
        }
    end

    return v2
end

local function getAllDiscountSummaryEntries(a1, a2) -- Line: 121; upvalues: DiscountTypeEnum (val)
    local discountInformation
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        discountInformation = j.discountInformation

        if discountInformation ~= nil and discountInformation.discounts ~= nil then
            for k, n in discountInformation.discounts do
                if a2[n.discountCampaign] ~= nil then
                    table.insert(
                        v1,
                        {
                            type = DiscountTypeEnum.Uncategorized,
                            amountInRobux = n.robuxDiscountAmount,
                            percent = n.robuxDiscountPercentage,
                            localizedDiscountAttribution = n.localizedDiscountAttribution,
                        }
                    )
                end
            end
        end
    end

    return v1
end

local u74 = {}

return function(a1, a2, a3)
    -- Line: 146
    -- upvalues: useAXCatalogStoreContext (val), useNetworking (val), useDispatch (val), useSignalState (val)
    -- upvalues: React (val), buildItemsForOffersCartPricingRequest (val), useLocalization (val), ToastType (val)
    -- upvalues: SetCurrentToastMessage (val), tutils (val), postCartPricingForOffers (val), Cryo (val), u74 (ref)
    -- upvalues: getOffersAvailableMap (val), getDiscountedItemsFromItemsData (val)
    -- upvalues: calculateTotalDiscountFromSelectedOffers (val), getAllDiscountSummaryEntries (val), mutedError (val)
    -- upvalues: decodeLuauUnicodeEscapes (val)
    -- types: a2: boolean, a3: boolean
    local catalogOffersBannerStore = (useAXCatalogStoreContext()).catalogOffersBannerStore
    local u7 = useNetworking()
    local u9 = useDispatch()
    local u12 = useSignalState(catalogOffersBannerStore.getPayload)
    local v1, u17 = React.useState(nil)
    local v2, u22 = React.useState({})
    local v3, u27 = React.useState({})
    local v4, u32 = React.useState(0)
    local v5, u37 = React.useState({})
    local u41 = React.useRef(false)
    local u44 = buildItemsForOffersCartPricingRequest(a1)
    local u48 = React.useRef({})
    local u51 = useLocalization({
        fetchFailed = "Feature.Catalog.Title.Checkout.OfferFailedToFetch",
        toggleFailed = "Feature.Catalog.Title.Checkout.OfferFailedToUpdate",
    })
    local v6 = {u9}
    local u57 = React.useCallback(
        function(a1) -- Line: 173; upvalues: ToastType (upval), u9 (val), SetCurrentToastMessage (upval)
            local v1 = {isLocalized = true, toastMessage = a1, toastType = ToastType.NetworkingError}
            u9(SetCurrentToastMessage(v1))
        end,
        v6
    )
    local v7 = {u7, u44, u12, a3, u57, u51}

    React.useEffect(
        function()
            -- Line: 182
            -- upvalues: u12 (val), a3 (val), u44 (val), tutils (upval), u48 (val), postCartPricingForOffers (upval)
            -- upvalues: u7 (val), Cryo (upval), u74 (upval), getOffersAvailableMap (upval), u17 (val), u22 (val)
            -- upvalues: u27 (val), getDiscountedItemsFromItemsData (upval), u32 (val)
            -- upvalues: calculateTotalDiscountFromSelectedOffers (upval), u37 (val)
            -- upvalues: getAllDiscountSummaryEntries (upval), mutedError (upval), u57 (val), u51 (val)
            if u12 and a3 and #u44 ~= 0 and not tutils.deepEqual(u44, u48.current) then
                u48.current = u44
                ;((postCartPricingForOffers(
                    u7,
                    {
                        featureKey = "MARKETPLACE_CART",
                        items = u44,
                        unselectedOffers = Cryo.Dictionary.keys(u74),
                    }
                )):andThen(function(a1)
                    -- Line: 200
                    -- upvalues: getOffersAvailableMap (upval), u17 (upval), u22 (upval), u27 (upval)
                    -- upvalues: getDiscountedItemsFromItemsData (upval), u32 (upval)
                    -- upvalues: calculateTotalDiscountFromSelectedOffers (upval), u37 (upval)
                    -- upvalues: getAllDiscountSummaryEntries (upval), mutedError (upval)
                    if a1 and a1.items then
                        local v1 = getOffersAvailableMap(a1.availableOffers)
                        u17(a1.savingsSummary)
                        u22(v1)
                        u27((getDiscountedItemsFromItemsData(a1.items, v1)))
                        u32((calculateTotalDiscountFromSelectedOffers(a1.items, v1)))
                        u37((getAllDiscountSummaryEntries(a1.items, v1)))

                        return
                    end

                    mutedError("marketplace-sales/v1/cart-pricing did not return items in payload")
                end)):catch(function(a1) -- Line: 214; upvalues: u57 (upval), u51 (upval)
                    u57(u51.fetchFailed)
                end)
            end
        end,
        v7
    )

    v7 = {a2}
    React.useEffect(
        function() -- Line: 226; upvalues: a2 (val), u48 (val), u17 (val), u22 (val), u27 (val), u32 (val), u37 (val)
            if not a2 then
                u48.current = {}
                u17(nil)
                u22({})
                u27({})
                u32(0)
                u37({})
            end
        end,
        v7
    )

    v7 = {u7, u44, u57, u51}
    local v8 = React.useCallback(
        function(a1)
            -- Line: 238
            -- upvalues: u41 (val), u74 (upval), postCartPricingForOffers (upval), u7 (val), u44 (val), Cryo (upval)
            -- upvalues: getOffersAvailableMap (upval), u17 (val), u22 (val), u27 (val)
            -- upvalues: getDiscountedItemsFromItemsData (upval), u32 (val)
            -- upvalues: calculateTotalDiscountFromSelectedOffers (upval), u37 (val)
            -- upvalues: getAllDiscountSummaryEntries (upval), mutedError (upval), u57 (val), u51 (val)
            if u41.current then
                return
            end

            u41.current = true
            local u7_2 = table.clone(u74)

            if not u74[a1] then
                u74[a1] = true
            else
                u74[a1] = nil
            end

            ;((postCartPricingForOffers(
                u7,
                {
                    featureKey = "MARKETPLACE_CART",
                    items = u44,
                    unselectedOffers = Cryo.Dictionary.keys(u74),
                }
            )):andThen(function(a1)
                -- Line: 260
                -- upvalues: getOffersAvailableMap (upval), u17 (upval), u22 (upval), u27 (upval)
                -- upvalues: getDiscountedItemsFromItemsData (upval), u32 (upval)
                -- upvalues: calculateTotalDiscountFromSelectedOffers (upval), u37 (upval)
                -- upvalues: getAllDiscountSummaryEntries (upval), mutedError (upval), u41 (upval)
                if not a1 or not a1.items then
                    mutedError("marketplace-sales/v1/cart-pricing did not return items in payload")
                else
                    local v1 = getOffersAvailableMap(a1.availableOffers)
                    u17(a1.savingsSummary)
                    u22(v1)
                    u27((getDiscountedItemsFromItemsData(a1.items, v1)))
                    u32((calculateTotalDiscountFromSelectedOffers(a1.items, v1)))
                    u37((getAllDiscountSummaryEntries(a1.items, v1)))
                end

                u41.current = false
            end)):catch(function(a1)
                -- Line: 276
                -- upvalues: u74 (upval), u7_2 (val), u57 (upval), u51 (upval), u41 (upval)
                u74 = u7_2
                u57(u51.toggleFailed)

                u41.current = false
            end)
        end,
        v7
    )

    return {
        offersAvailable = v2,
        discountedItemsFromOffers = v3,
        totalSelectedOffersDiscount = v4,
        discountSummaryEntriesFromOffers = v5,
        savingsSummary = if not v1 then nil else decodeLuauUnicodeEscapes(v1),
        handleDeselectOfferId = v8,
    }
end