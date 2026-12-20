-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.useCheckoutPageViewModel
-- Decompile time: 67.29 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local NotificationService = game:GetService("NotificationService")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local tutils = require(Parent.tutils)
local mutedError = require(Parent.Loggers).mutedError

require(Parent.Http)

local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = require(Parent.SignalsReact)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local ToastRodux = require(Parent.ToastRodux)
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local Cryo = require(Parent.Cryo)
local SharedFlags = require(Parent.SharedFlags)
local RobloxEventReceiver = require(Parent.RealtimeDelivery).RobloxEventReceiver

require(AvatarExperienceCatalog.Components.Checkout.CheckoutPage)

local getDeselectedItemPosition = require(AvatarExperienceCatalog.Components.Checkout.getDeselectedItemPosition)
local PurchaseItemsSuccessThunk = require(AvatarExperienceCatalog.State.Thunks.PurchaseItemsSuccessThunk)
local SaveAsAvatarThunk = require(AvatarExperienceCatalog.State.Thunks.SaveAsAvatarThunk)
local SaveAsMakeupLookThunk = require(AvatarExperienceCatalog.State.Thunks.SaveAsMakeupLookThunk)
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local SetSelectedTimedOption = require(AvatarExperienceCatalog.State.Actions.SetSelectedTimedOption)
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local Constants = AvatarExperienceCommon.Constants
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local ToastType = ToastRodux.Enums.ToastType
local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
local DiscountTypeEnum = AvatarExperienceCommon.Enums.DiscountTypeEnum
local PurchaseItems = require(AvatarExperienceCatalog.Requests.PurchaseItems)
local getRobloxSubscriptionProducts = RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProducts
local avatarLastEquippedStateStore = AvatarExperienceCommon.Stores.AvatarLastEquippedStateStore.avatarLastEquippedStateStore
local mapPurchaseItemsResponse = require(AvatarExperienceCatalog.Requests.PurchaseItems.mapPurchaseItemsResponse)
local getEquippableAssetsFromTryOnItems = require(AvatarExperienceCatalog.Utils.TryOns.getEquippableAssetsFromTryOnItems)
local getTryOnItemsContainsOnlyMakeupTypes = require(AvatarExperienceCatalog.Utils.TryOns.getTryOnItemsContainsOnlyMakeupTypes)
local getTryOnItemReducerKey = AvatarExperienceCommon.Utils.getTryOnItemReducerKey

require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)

local getIsInsufficientRobuxError = AvatarExperienceCommon.Utils.getIsInsufficientRobuxError
local useAXCatalogStoreContext = require(AvatarExperienceCatalog.Context.useAXCatalogStoreContext)
local useOffersCartPricingCalculationsForCartItems = require(AvatarExperienceCatalog.Hooks.useOffersCartPricingCalculationsForCartItems)
local useSignalState = SignalsReact.useSignalState
local useNetworking = AvatarExperienceCommon.Hooks.useNetworking
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useNavigation = require(Parent.Navigation).useNavigation
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local useSaveOptionsStoredValues = require(AvatarExperienceCatalog.Hooks.useSaveOptionsStoredValues)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local sendPartialUnifiedEventForDeferredAction = AvatarExperienceAnalytics.sendPartialUnifiedEventForDeferredAction
local getUnifiedLoggingSurface = AvatarExperienceAnalytics.Utils.getUnifiedLoggingSurface
local getMarketplaceUnifiedAssetType = AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedAssetType
local getMarketplaceUnifiedBundleType = AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedBundleType
local sendUnifiedEventsForMultiItemShopping = AvatarExperienceAnalytics.sendUnifiedEventsForMultiItemShopping
local getUnifiedEventsForMIS = AvatarExperienceAnalytics.Utils.getUnifiedEventsForMIS
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedSelectionListStore = AvatarExperienceAnalytics.Store.UnifiedSelectionListStore
local CartIdService = AvatarExperienceAnalytics.Lib.CartIdService
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXDurablesForMIS = AvatarExperienceFlags.FFlagAXDurablesForMIS
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagAXMISWithOffers = AvatarExperienceFlags.FFlagAXMISWithOffers
local FFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlags.FFlagAXEnableExpiredUserLookCheckout
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlags.FFlagAXCatalogMakeupSupport
local FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup = AvatarExperienceFlags.FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlags.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local FFlagAXMISSaveWearFix = AvatarExperienceFlags.FFlagAXMISSaveWearFix
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMaxPriceForDiscountInclusive
local reportBackgroundUserActionCounter = AvatarExperienceAnalytics.reportBackgroundUserActionCounter
local u216 = game:DefineFastFlag("AXFixSelectUserRobloxSubscriptionNil", false)

local function selectTryOnLookId(a1) -- Line: 102
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.LookId
end

local u219 = nil

if FFlagAXCatalogMakeupSupport then
    function u219(a1) -- Line: 108
        return a1.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookId
    end
end

local u223 = nil
local u224 = nil

if FFlagAXMISEnableMultiShoppingUnifiedEvents then
    function u223(a1) -- Line: 115
        return a1.AvatarExperience.AvatarScene.OutfitTryOn.LookAnalyticsInfo
    end

    function u224(a1) -- Line: 119
        return a1.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookAnalyticsInfo
    end
end

local function selectAvatarSceneLooks(a1) -- Line: 124
    return a1.AvatarExperience.AvatarScene.Looks
end

local function selectScreenSize(a1) -- Line: 128
    return a1.ScreenSize
end

local function selectTryOnItems(a1) -- Line: 132
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
end

local function selectTryOnBodyColor3s(a1) -- Line: 136
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.BodyColor3s
end

local function selectTryOnBodyScales(a1) -- Line: 140
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.Scale
end

local function selectTryOnBodyPartColorRangeIds(a1) -- Line: 144
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.BodyPartColorRangeIds
end

local function selectAssetInfos(a1) -- Line: 148
    return a1.AvatarExperience.Common.AssetInfos or {}
end

local function selectBundleInfos(a1) -- Line: 152
    return a1.AvatarExperience.Common.BundleInfos or {}
end

local function selectCollectibles(a1) -- Line: 156
    return a1.AvatarExperience.Common.Collectibles or {}
end

local function selectLocalUserId(a1) -- Line: 160
    return a1.LocalUserId
end

local function selectShouldTryOnWithoutEquippedItems(a1) -- Line: 164
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.ShouldTryOnWithoutEquippedItems
end

local function selectUserRobux(a1) -- Line: 168
    local LocalUserId = a1.LocalUserId

    if LocalUserId and a1.UserRobux then
        return a1.UserRobux[LocalUserId]
    end

    return nil
end

local function u237(a1) -- Line: 176; upvalues: u216 (val)
    local LocalUserId = a1.LocalUserId

    if LocalUserId and a1.Users then
        if u216 and not a1.Users[LocalUserId] then
            return false
        end

        return a1.Users[LocalUserId].hasRobloxSubscription
    end

    return false
end

local function selectItemInfoForTryOnItems(a1) -- Line: 192; upvalues: Constants (val), FFlagAXDurablesForMIS (val)
    local collectibleItemId, v1, v2, v3
    local TryOnItems = a1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
    local AssetInfos = a1.AvatarExperience.Common.AssetInfos or {}
    local BundleInfos = a1.AvatarExperience.Common.BundleInfos or {}
    local Collectibles = a1.AvatarExperience.Common.Collectibles or {}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in TryOnItems, v5, v6 do
        if j.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
            v1 = if j.itemType ~= Enum.AvatarItemType.Asset.Name then
                BundleInfos[j.itemId]
            else
                AssetInfos[j.itemId]
            collectibleItemId = if not v1 then nil else v1.collectibleItemId
            v2 = if not collectibleItemId then
                nil
            else
                if not Collectibles.CollectiblesItemInfo then
                    nil
                else
                    Collectibles.CollectiblesItemInfo[collectibleItemId]

            if v1 and collectibleItemId and v2 then
                v3 = if not Collectibles.CollectiblesResellableInstances then
                    nil
                else
                    Collectibles.CollectiblesResellableInstances[collectibleItemId]
                table.insert(
                    v4,
                    {
                        itemId = j.itemId,
                        itemType = j.itemType,
                        itemData = v1,
                        collectibleItemId = collectibleItemId,
                        ordering = j.itemRecency,
                        collectibleItemInfo = v2,
                        resellableInstances = v3,
                        selectedTimedOptionIndex = if not FFlagAXDurablesForMIS then nil else j.selectedTimedOptionIndex,
                    }
                )
            end
        else
            table.insert(
                v4,
                {
                    itemId = j.itemId,
                    itemType = j.itemType,
                    itemData = j.itemData,
                    collectibleItemId = j.itemId,
                    ordering = j.itemRecency,
                }
            )
        end
    end

    return v4
end

local function u245(a1, a2) -- Line: 240
    local discountInformation, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        v1 = table.clone(j)

        if v5[v1.collectibleItemId] then
            discountInformation = v5[v1.collectibleItemId].discountInformation or {}
            v1.discountInformation = discountInformation
            v1.priceInRobuxDiscountedByOffers = v5[v1.collectibleItemId].priceInRobux
            v1.offerApplied = #v5[v1.collectibleItemId].offerIdsApplied > 0
        end

        table.insert(v2, v1)
    end

    return v2
end

return function(a1)
    -- Line: 272
    -- upvalues: Parent (val), useAXCatalogStoreContext (val), useNavigation (val), useAvatarRoute (val)
    -- upvalues: useNetworking (val), useDispatch (val), FFlagAXMISWithOffers (val), useSaveOptionsStoredValues (val)
    -- upvalues: useSignalState (val), FFlagAXUnifiedEventStrictPayloads (val), useSelector (val)
    -- upvalues: selectScreenSize (val), FFlagAXMISWithBlackbird (val), React (val), selectTryOnItems (val)
    -- upvalues: tutils (val), selectTryOnBodyColor3s (val), selectTryOnBodyScales (val)
    -- upvalues: selectTryOnBodyPartColorRangeIds (val), selectTryOnLookId (val), FFlagAXCatalogMakeupSupport (val)
    -- upvalues: u219 (ref), FFlagAXMISEnableMultiShoppingUnifiedEvents (val), u223 (ref), u224 (ref)
    -- upvalues: selectAvatarSceneLooks (val), selectItemInfoForTryOnItems (val)
    -- upvalues: selectShouldTryOnWithoutEquippedItems (val), selectLocalUserId (val), selectUserRobux (val), u237 (val)
    -- upvalues: useLocalization (val), LocalizationRoactContext (val), useAppPolicy (val), useNavigationFocus (val)
    -- upvalues: FFlagAXEnableExpiredUserLookCheckout (val), RobloxEventReceiver (val), NotificationService (val)
    -- upvalues: AvatarScreen (val), getRobloxSubscriptionProducts (val), mutedError (val)
    -- upvalues: useOffersCartPricingCalculationsForCartItems (val), Cryo (val), Constants (val)
    -- upvalues: reportBackgroundUserActionCounter (val), UnifiedEventLogEnums (val), getDeselectedItemPosition (val)
    -- upvalues: UnifiedSelectionListStore (val), CartIdService (val), getMarketplaceUnifiedAssetType (val)
    -- upvalues: getMarketplaceUnifiedBundleType (val), sendPartialUnifiedEventForDeferredAction (val)
    -- upvalues: getUnifiedLoggingSurface (val), FFlagAXDurablesForMIS (val), SetSelectedTimedOption (val), u245 (val)
    -- upvalues: FIntBlackbirdUpsellMinPriceForDiscountInclusive (val)
    -- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (val), ToastType (val), SetCurrentToastMessage (val)
    -- upvalues: getTryOnItemsContainsOnlyMakeupTypes (val), FFlagAXMISSaveWearFix (val), SaveAsMakeupLookThunk (val)
    -- upvalues: SaveAsAvatarThunk (val), getTryOnItemReducerKey (val)
    -- upvalues: FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup (val), avatarLastEquippedStateStore (val)
    -- upvalues: getEquippableAssetsFromTryOnItems (val), PurchaseItemsSuccessThunk (val), DiscountTypeEnum (val)
    -- upvalues: CloseCentralOverlay (val), Promise (val), AvatarScreenProperties (val), getUnifiedEventsForMIS (val)
    -- upvalues: sendUnifiedEventsForMultiItemShopping (val), PurchaseItems (val), mapPurchaseItemsResponse (val)
    -- upvalues: getIsInsufficientRobuxError (val)
    -- types: a1: table
    local u1376, v1, v2, v3, v4, v5, v6, v7
    local PurchasePromptLite = require(Parent.PurchasePromptLite)
    local shoppingCartStore = useAXCatalogStoreContext().shoppingCartStore
    local u9 = useNavigation()
    local u11 = useAvatarRoute()
    local u13 = useNetworking()
    local u15 = useDispatch()
    local u19 = if not FFlagAXMISWithOffers then nil else useSaveOptionsStoredValues()
    local u23 = useSignalState(shoppingCartStore.getItems)
    local u28 = if not FFlagAXUnifiedEventStrictPayloads then nil else useSelector(selectScreenSize)
    local u34 = if not FFlagAXMISWithBlackbird then
        nil
    else
        useSignalState(shoppingCartStore.getDiscounts)
    local v8 = useSignalState(shoppingCartStore.getCanPurchase)
    local u41 = useSignalState(shoppingCartStore.getPurchasableItemsTotalPriceInRobux)
    local u44 = useSignalState(shoppingCartStore.getPurchasableItemsTotalOriginalPriceInRobux)
    local v9 = useSignalState(shoppingCartStore.getErroredItemCount)
    local u56 = nil
    local u57 = nil

    if FFlagAXMISWithOffers then
        local v10, v11 = React.useState(false)
        u56 = v10
        u57 = v11
    end

    local u71, u72 = React.useState(if not FFlagAXMISWithOffers then true else if not u19 then true else u19.getWearAfterPurchase())
    local u84, u85 = React.useState(if not FFlagAXMISWithOffers then false else if not u19 then false else u19.getAddToAvatars())
    local v12, u90 = React.useState(false)
    local v13 = nil
    local u100 = nil

    if FFlagAXMISWithBlackbird then
        local v14
        v1, v14 = React.useState({})
        v13 = v1
        u100 = v14
    end

    v1 = nil
    local u110 = nil

    if FFlagAXMISWithOffers then
        local v15, v16 = React.useState(false)
        v1 = v15
        u110 = v16
    end

    local u115 = useSelector(selectTryOnItems, tutils.deepEqual)
    local u120 = useSelector(selectTryOnBodyColor3s, tutils.deepEqual)
    local u125 = useSelector(selectTryOnBodyScales, tutils.deepEqual)
    local u130 = useSelector(selectTryOnBodyPartColorRangeIds, tutils.deepEqual)
    local u133 = useSelector(selectTryOnLookId)
    local u138 = if not FFlagAXCatalogMakeupSupport then nil else useSelector(u219)
    local u143 = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else useSelector(u223)
    local u148 = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else useSelector(u224)
    local u153 = useSelector(selectAvatarSceneLooks, tutils.deepEqual)
    local u158 = useSelector(selectItemInfoForTryOnItems, tutils.deepEqual)
    local u161 = useSelector(selectShouldTryOnWithoutEquippedItems)
    local u164 = useSelector(selectLocalUserId)
    local u167 = useSelector(selectUserRobux)
    local u172 = if not FFlagAXMISWithBlackbird then nil else useSelector(u237)
    local u191 = useLocalization({
        purchaseFailedTitle = "Feature.Catalog.Title.Checkout.PurchaseFailedSingular",
        purchaseFailedUnknownError = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
        purchaseFailedButton = "Feature.Avatar.Action.GotIt",
        characterSavedHeading = "Feature.Avatar.Heading.LooksAvatarSaved",
        characterSavedMsg = "Feature.Avatar.Message.LooksAvatarSaved",
        purchaseFailedTitlePlural = {"Feature.Catalog.Title.Checkout.PurchaseFailedPlural", count = #u23},
    })
    local u195 = React.useContext(LocalizationRoactContext)
    local u198 = useAppPolicy(function(a1) -- Line: 344
        return a1.getDisableResellingCollectiblesForCompliance()
    end)
    local u203 = if not FFlagAXMISWithBlackbird then
        nil
    else
        useAppPolicy(function(a1) -- Line: 348
            return a1.getDisableBlackbirdEntrypoints()
        end)
    local u207 = React.useRef(false)
    local u209 = useNavigationFocus()
    local u221 = nil

    if FFlagAXEnableExpiredUserLookCheckout then
        v2 = React.useMemo(
            function() -- Line: 362; upvalues: RobloxEventReceiver (upval), NotificationService (upval)
                return RobloxEventReceiver.new(NotificationService)
            end,
            {}
        )
        u221 = React.useRef(nil)

        if v2 ~= nil then
            u221.current = v2:observeEvent(
                "AvatarAssetOwnershipNotifications",
                function()
                    -- Line: 370
                    -- upvalues: FFlagAXEnableExpiredUserLookCheckout (upval), u11 (val), AvatarScreen (upval), u9 (val)
                    if (if not FFlagAXEnableExpiredUserLookCheckout then
                        nil
                    else
                        u11 and u11.current and u11.current.name)
                        == AvatarScreen.ExpiredUserLookCheckout then
                        u9.pop(2)
                    end
                end
            )
        end
    end

    React.useEffect(
        function()
            -- Line: 384
            -- upvalues: a1 (val), u167 (val), FFlagAXMISWithBlackbird (upval), getRobloxSubscriptionProducts (upval)
            -- upvalues: u100 (ref), mutedError (upval), FFlagAXEnableExpiredUserLookCheckout (upval), u221 (ref)
            if a1.fetchUserRobux and not u167 then
                a1.fetchUserRobux()
            end

            if FFlagAXMISWithBlackbird then
                ((getRobloxSubscriptionProducts()):andThen(function(a1) -- Line: 392; upvalues: u100 (upval)
                    u100(a1)
                end)):catch(function(a1) -- Line: 395; upvalues: mutedError (upval)
                    mutedError("CheckoutPageViewModel", "Failed to fetch Roblox subscription products: " .. tostring(a1))
                end)
            end

            return function() -- Line: 403; upvalues: FFlagAXEnableExpiredUserLookCheckout (upval), u221 (upval)
                if FFlagAXEnableExpiredUserLookCheckout and u221.current ~= nil then
                    u221.current:disconnect()

                    u221.current = nil
                end
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v17 = {u209, a1.fetchUserRobux}

    useEffect_2(
        function() -- Line: 415; upvalues: u209 (val), u207 (val), a1 (val)
            if u209 and u207.current and a1.fetchUserRobux then
                a1.fetchUserRobux()

                u207.current = false
            end
        end,
        v17
    )

    v17 = {
        shoppingCartStore,
        u158,
        u198,
        u9,
        if not FFlagAXEnableExpiredUserLookCheckout then nil else u11,
    }
    React.useLayoutEffect(
        function()
            -- Line: 424
            -- upvalues: shoppingCartStore (val), u158 (val), u198 (val), FFlagAXMISWithOffers (upval), u110 (ref)
            -- upvalues: FFlagAXEnableExpiredUserLookCheckout (upval), u11 (val), AvatarScreen (upval), u9 (val)
            shoppingCartStore.syncFromTryOns(u158, u198)

            if FFlagAXMISWithOffers then
                u110(true)
            end

            local current = if not FFlagAXEnableExpiredUserLookCheckout then
                nil
            else
                u11 and u11.current and u11.current.name

            if not FFlagAXEnableExpiredUserLookCheckout then
                if u158 and #u158 <= 0 then
                    u9.goBack()
                end

                return
            end

            if u158 and #u158 <= 0 then
                if current ~= AvatarScreen.Checkout
                    and current ~= AvatarScreen.ExpiredUserLookCheckout then
                    return
                end

                u9.goBack()
            end
        end,
        v17
    )

    v17 = {u11}
    v2 = React.useMemo(
        function()
            -- Line: 460
            -- upvalues: u11 (val), FFlagAXEnableExpiredUserLookCheckout (upval), AvatarScreen (upval)
            local current = u11 and u11.current and u11.current.name

            if not FFlagAXEnableExpiredUserLookCheckout then
                return current == AvatarScreen.Checkout
            end

            local v1 = true

            if current ~= AvatarScreen.ExpiredUserLookCheckout then
                v1 = current == AvatarScreen.Checkout
            end

            return v1
        end,
        v17
    )
    local u371 = nil

    if FFlagAXMISWithOffers then
        u371 = useOffersCartPricingCalculationsForCartItems(u23, v2, v1)
    end

    local useMemo_3 = React.useMemo
    local v18 = {}
    local onOpenItemDetailsPage = a1.onOpenItemDetailsPage
    local onRemoveItem = a1.onRemoveItem
    local discountedItemsFromOffers = if not FFlagAXMISWithOffers then
        nil
    else
        u371.discountedItemsFromOffers
    v18[1] = u23
    v18[2] = if not FFlagAXUnifiedEventStrictPayloads then nil else u28
    v18[3] = if not FFlagAXUnifiedEventStrictPayloads then nil else u11
    v18[4] = onOpenItemDetailsPage
    v18[5] = onRemoveItem
    v18[6] = if not FFlagAXDurablesForMIS then nil else shoppingCartStore
    v18[7] = if not FFlagAXDurablesForMIS then nil else u15
    v18[8] = discountedItemsFromOffers
    v17 = useMemo_3(
        function()
            -- Line: 476
            -- upvalues: u23 (val), Cryo (upval), Constants (upval), a1 (val), reportBackgroundUserActionCounter (upval)
            -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), UnifiedEventLogEnums (upval)
            -- upvalues: FFlagAXUnifiedEventStrictPayloads (upval), getDeselectedItemPosition (upval)
            -- upvalues: UnifiedSelectionListStore (upval), CartIdService (upval)
            -- upvalues: getMarketplaceUnifiedAssetType (upval), getMarketplaceUnifiedBundleType (upval), u28 (val)
            -- upvalues: sendPartialUnifiedEventForDeferredAction (upval), getUnifiedLoggingSurface (upval), u11 (val)
            -- upvalues: FFlagAXDurablesForMIS (upval), shoppingCartStore (val), u15 (val)
            -- upvalues: SetSelectedTimedOption (upval), FFlagAXMISWithOffers (upval), u371 (ref), u245 (upval)
            local join, v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in u23, v3, v4 do
                join = Cryo.Dictionary.join
                v1 = {
                    onActivated = function() -- Line: 482; upvalues: j (val), Constants (upval), a1 (upval)
                        if j.itemId == Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
                            return
                        end

                        if a1.onOpenItemDetailsPage then
                            a1.onOpenItemDetailsPage(j.itemId, j.itemType, j.itemSubType)
                        end
                    end,
                    onRemove = function()
                        -- Line: 491
                        -- upvalues: a1 (upval), reportBackgroundUserActionCounter (upval), j (val)
                        -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), UnifiedEventLogEnums (upval)
                        -- upvalues: FFlagAXUnifiedEventStrictPayloads (upval), getDeselectedItemPosition (upval)
                        -- upvalues: UnifiedSelectionListStore (upval), CartIdService (upval)
                        -- upvalues: getMarketplaceUnifiedAssetType (upval), getMarketplaceUnifiedBundleType (upval)
                        -- upvalues: i (val), u28 (upval), sendPartialUnifiedEventForDeferredAction (upval)
                        -- upvalues: getUnifiedLoggingSurface (upval), u11 (upval)
                        if a1.onRemoveItem then
                            reportBackgroundUserActionCounter.reportIfAvatarBackgroundAsset("RemoveTryOn", j.itemType, j.itemSubType)
                            a1.onRemoveItem(j.itemId, j.itemType)

                            if FFlagAXMISEnableMultiShoppingUnifiedEvents then
                                local v1
                                local ASSET = nil

                                if j.itemType == "Asset" then
                                    ASSET = UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
                                elseif j.itemType == "Bundle" then
                                    ASSET = UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
                                end

                                local gridPositionRow = nil
                                local gridPositionColumn = nil
                                local elementSizeHeight = nil
                                local elementSizeWidth = nil
                                local screenSizeHeight = nil
                                local screenSizeWidth = nil

                                if FFlagAXUnifiedEventStrictPayloads then
                                    v1 = getDeselectedItemPosition(UnifiedSelectionListStore.getSelectionList(), j.itemId, ASSET)
                                    gridPositionRow = v1.gridPositionRow
                                    gridPositionColumn = v1.gridPositionColumn
                                    elementSizeHeight = v1.elementSizeHeight
                                    elementSizeWidth = v1.elementSizeWidth
                                    screenSizeHeight = v1.screenSizeHeight
                                    screenSizeWidth = v1.screenSizeWidth
                                end

                                v1 = {
                                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_DESELECTED,
                                    cartId = CartIdService.getCartId(),
                                    itemId = j.itemId,
                                    itemType = if not FFlagAXUnifiedEventStrictPayloads then
                                        ASSET
                                    else
                                        if j.itemType ~= "Asset" then
                                            UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
                                        else
                                            UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET,
                                    assetType = if j.itemType ~= "Asset" then
                                        nil
                                    else
                                        if not FFlagAXUnifiedEventStrictPayloads then
                                            j.itemSubType
                                        else
                                            getMarketplaceUnifiedAssetType(j.itemSubType),
                                    bundleType = if j.itemType ~= "Asset" then
                                        if not FFlagAXUnifiedEventStrictPayloads then
                                            j.itemSubType
                                        else
                                            getMarketplaceUnifiedBundleType(j.itemSubType)
                                    else
                                        nil,
                                    gridPositionRow = if not FFlagAXUnifiedEventStrictPayloads then
                                        nil
                                    else
                                        gridPositionRow or i,
                                    gridPositionColumn = if not FFlagAXUnifiedEventStrictPayloads then
                                        nil
                                    else
                                        gridPositionColumn or 1,
                                    elementSizeHeight = if not FFlagAXUnifiedEventStrictPayloads then nil else elementSizeHeight,
                                    elementSizeWidth = if not FFlagAXUnifiedEventStrictPayloads then nil else elementSizeWidth,
                                    screenSizeHeight = if not FFlagAXUnifiedEventStrictPayloads then
                                        nil
                                    else
                                        screenSizeHeight
                                            or (if not u28 then nil else math.round(u28.Y)),
                                    screenSizeWidth = if not FFlagAXUnifiedEventStrictPayloads then
                                        nil
                                    else
                                        screenSizeWidth
                                            or (if not u28 then nil else math.round(u28.X)),
                                }
                                sendPartialUnifiedEventForDeferredAction(
                                    v1,
                                    if not FFlagAXUnifiedEventStrictPayloads then
                                        nil
                                    else
                                        {surface = getUnifiedLoggingSurface(u11)}
                                )
                            end
                        end
                    end,
                    onTimedOptionPriceChanged = if not FFlagAXDurablesForMIS then
                        nil
                    else
                        function(a1, a2)
                            -- Line: 585
                            -- upvalues: shoppingCartStore (upval), j (val), Cryo (upval), u15 (upval)
                            -- upvalues: SetSelectedTimedOption (upval)
                            -- types: a1: number, a2: number?
                            if shoppingCartStore.updateItemPrice then
                                if j.timedOptions then
                                    local v1 = Cryo.List.findWhere(
                                        j.timedOptions,
                                        function(a1) -- Line: 590; upvalues: a2 (val)
                                            return a1.days == a2
                                        end
                                    )
                                        or #j.timedOptions
                                    u15(
                                        SetSelectedTimedOption({
                                            itemId = j.itemId,
                                            itemType = j.itemType,
                                            selectedTimedOptionIndex = v1,
                                        })
                                    )
                                end

                                shoppingCartStore.updateItemPrice(j.itemId, j.itemType, a1, a2)
                            end
                        end,
                }

                table.insert(v2, (join(j, v1)))
            end

            if FFlagAXMISWithOffers
                and u371.discountedItemsFromOffers
                and #Cryo.Dictionary.keys(u371.discountedItemsFromOffers) > 0 then
                v2 = u245(v2, u371.discountedItemsFromOffers)
            end

            return v2
        end,
        v18
    )

    if not FFlagAXEnableExpiredUserLookCheckout then
        v3 = nil
    else
        v4 = {u11}
        v3 = React.useMemo(
            function() -- Line: 637; upvalues: u11 (val), AvatarScreen (upval)
                return (u11 and u11.current and u11.current.name)
                    == AvatarScreen.ExpiredUserLookCheckout
            end,
            v4
        )
    end

    if not FFlagAXMISWithBlackbird then
        v18 = nil
    else
        local useMemo_5 = React.useMemo
        v5 = {}
        local offersAvailable = if not FFlagAXMISWithOffers then nil else u371.offersAvailable
        v5[1] = u172
        v5[2] = u203
        v5[3] = u23
        v5[4] = offersAvailable
        v18 = useMemo_5(
            function()
                -- Line: 645
                -- upvalues: u172 (val), u203 (val), FFlagAXMISWithOffers (upval), Cryo (upval), u371 (ref), u23 (val)
                -- upvalues: FIntBlackbirdUpsellMinPriceForDiscountInclusive (upval)
                -- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (upval)
                if not u172 and not u203 then
                    local priceInRobux

                    if FFlagAXMISWithOffers then
                        if FFlagAXMISWithOffers
                            and #Cryo.Dictionary.keys(u371.offersAvailable) == 0 then
                            for i, j in u23 do
                                priceInRobux = j.priceInRobux

                                if FIntBlackbirdUpsellMinPriceForDiscountInclusive <= priceInRobux
                                    and j.priceInRobux <= FIntBlackbirdUpsellMaxPriceForDiscountInclusive then
                                    if not j.isOwned then
                                        return true
                                    end

                                    if j.isOwned and j.expirationTime then
                                        return true
                                    end
                                end
                            end
                        end

                        return false
                    end

                    for k, n in u23 do
                        priceInRobux = n.priceInRobux

                        if FIntBlackbirdUpsellMinPriceForDiscountInclusive <= priceInRobux
                            and n.priceInRobux <= FIntBlackbirdUpsellMaxPriceForDiscountInclusive then
                            if not n.isOwned then
                                return true
                            end

                            if n.isOwned and n.expirationTime then
                                return true
                            end
                        end
                    end
                end

                return false
            end,
            v5
        )
    end

    local useCallback = React.useCallback
    local v19 = {a1.onRemoveItem, u115, u9}
    v4 = useCallback(
        function(a1_2, a2, a3) -- Line: 676; upvalues: a1 (val); types: a1_2: string, a2: string, a3: string
            if a1.onRemoveItem then
                a1.onRemoveItem(a1_2, a2)
            end
        end,
        v19
    )
    local useCallback_2 = React.useCallback
    local v20 = {a1.onOpenItemDetailsPage}
    v5 = useCallback_2(
        function(a1_2, a2, a3) -- Line: 682; upvalues: a1 (val); types: a1_2: string, a2: string, a3: string
            if a1.onOpenItemDetailsPage then
                a1.onOpenItemDetailsPage(a1_2, a2, a3)
            end
        end,
        v20
    )
    local v21 = {u9}
    v19 = React.useCallback(
        function() -- Line: 688; upvalues: u9 (val), AvatarScreen (upval)
            u9.navigate(AvatarScreen.CartUnavailableItemsPrompt)
        end,
        v21
    )
    local v22 = {u71, if not FFlagAXMISWithOffers then nil else u19}
    v20 = React.useCallback(
        function() -- Line: 692; upvalues: u72 (val), u71 (val), FFlagAXMISWithOffers (upval), u19 (val)
            u72(not u71)

            if FFlagAXMISWithOffers and u19 then
                u19.setWearAfterPurchase(not u71)
            end
        end,
        v22
    )
    local v23 = {u84, if not FFlagAXMISWithOffers then nil else u19}
    v21 = React.useCallback(
        function() -- Line: 699; upvalues: u85 (val), u84 (val), FFlagAXMISWithOffers (upval), u19 (val)
            u85(not u84)

            if FFlagAXMISWithOffers and u19 then
                u19.setAddToAvatars(not u84)
            end
        end,
        v23
    )

    if not FFlagAXMISWithOffers then
        v22 = nil
    else
        local v24 = {u56}
        v22 = React.useCallback(
            function() -- Line: 707; upvalues: u57 (ref), u56 (ref)
                u57(not u56)
            end,
            v24
        )
    end

    local v25 = {u23, if not FFlagAXMISWithOffers then nil else u371}
    local u811 = React.useCallback(
        function()
            -- Line: 712
            -- upvalues: u23 (val), Constants (upval), FFlagAXMISWithOffers (upval), u371 (ref)
            -- upvalues: FFlagAXDurablesForMIS (upval)
            local priceInRobux, v1, v2
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in u23, v4, v5 do
                if j.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
                    v1 = if not FFlagAXMISWithOffers then
                        nil
                    else
                        u371.discountedItemsFromOffers[j.collectibleItemId]
                    v2 = {}
                    priceInRobux = if not FFlagAXMISWithOffers then
                        j.priceInRobux
                    else
                        if not v1 then j.priceInRobux else v1.priceInRobux
                    v2.agreedPriceRobux = priceInRobux
                    v2.collectibleProductId = j.collectibleProductId
                    v2.collectibleItemId = if not FFlagAXMISWithOffers then nil else j.collectibleItemId
                    v2.rentalOption = if not FFlagAXDurablesForMIS
                        or not j.selectedTimedOptionDays or not (0 < j.selectedTimedOptionDays) then
                        nil
                    else
                        {durationDays = j.selectedTimedOptionDays}
                    v2.offerIds = if not FFlagAXMISWithOffers then
                        nil
                    else
                        if not v1 then nil else v1.offerIdsApplied

                    table.insert(v3, v2)
                end
            end

            return v3
        end,
        v25
    )
    local v26 = {u15, u191}
    local u843 = React.useCallback(
        function() -- Line: 745; upvalues: u191 (val), ToastType (upval), u15 (val), SetCurrentToastMessage (upval)
            local v1 = {
                isLocalized = true,
                toastMessage = u191.characterSavedHeading,
                toastSubMessage = u191.characterSavedMsg,
                toastType = ToastType.SuccessConfirmation,
            }
            u15(SetCurrentToastMessage(v1))
        end,
        v26
    )
    local useCallback_9 = React.useCallback
    local v27 = {}
    local getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn = a1.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn
    v27[1] = u15
    v27[2] = u843
    v27[3] = getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn
    v27[4] = u153
    v27[5] = u133
    v27[6] = if not FFlagAXCatalogMakeupSupport then nil else u13
    v27[7] = if not FFlagAXCatalogMakeupSupport then nil else u138
    local u970 = useCallback_9(
        function(a1_2)
            -- Line: 755
            -- upvalues: FFlagAXCatalogMakeupSupport (upval), getTryOnItemsContainsOnlyMakeupTypes (upval), u153 (val)
            -- upvalues: u138 (val), u133 (val), FFlagAXMISSaveWearFix (upval), u15 (val), SaveAsMakeupLookThunk (upval)
            -- upvalues: u13 (val), a1 (val), SaveAsAvatarThunk (upval), u843 (val)
            if not FFlagAXCatalogMakeupSupport then
                local name_2 = "Avatar"

                if u153 and u153[u133] and u153[u133].name then
                    name_2 = u153[u133].name
                end

                u15(SaveAsAvatarThunk(name_2, a1.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn, a1_2, u843))

                return
            end

            local v1 = getTryOnItemsContainsOnlyMakeupTypes(a1_2)
            local name = if not v1 then "Avatar" else "Makeup"

            if u153 and u153[u138] and u153[u138].name then
                name = u153[u138].name
            end

            if u153 and u153[u133] and u153[u133].name then
                name = u153[u133].name
            end

            if not v1 then
                u15(SaveAsAvatarThunk(name, a1.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn, a1_2, u843))
                return
            end

            if FFlagAXMISSaveWearFix then
                u15(SaveAsMakeupLookThunk(u13, name, a1_2, nil, a1.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn))
                return
            end

            u15(SaveAsMakeupLookThunk(u13, name, a1_2))
        end,
        v27
    )
    local useCallback_10 = React.useCallback
    local v28 = {}
    local updateCartFromPurchaseResponse = shoppingCartStore.updateCartFromPurchaseResponse
    local onRemoveItem_2 = a1.onRemoveItem
    local fetchItemData = a1.fetchItemData
    local getBundleOutfitInfoFromProvidedTryOns = a1.getBundleOutfitInfoFromProvidedTryOns
    local getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn_2 = if not FFlagAXMISSaveWearFix then
        nil
    else
        a1.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn
    v28[1] = u15
    v28[2] = updateCartFromPurchaseResponse
    v28[3] = u71
    v28[4] = u84
    v28[5] = u120
    v28[6] = u125
    v28[7] = u130
    v28[8] = u161
    v28[9] = u970
    v28[10] = onRemoveItem_2
    v28[11] = fetchItemData
    v28[12] = getBundleOutfitInfoFromProvidedTryOns
    v28[13] = u138
    v28[14] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u133
    v28[15] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u153
    v28[16] = getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn_2
    local u1189 = useCallback_10(
        function(a1_2, a2)
            -- Line: 820
            -- upvalues: shoppingCartStore (val), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), u153 (val)
            -- upvalues: u133 (val), u138 (val), a1 (val), u15 (val), SetCurrentToastMessage (upval), u195 (val)
            -- upvalues: ToastType (upval), getTryOnItemReducerKey (upval), u84 (val), u970 (val)
            -- upvalues: FFlagAXMISSaveWearFix (upval), FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup (upval)
            -- upvalues: avatarLastEquippedStateStore (upval), u71 (val), getEquippableAssetsFromTryOnItems (upval)
            -- upvalues: PurchaseItemsSuccessThunk (upval), u161 (val), u120 (val), u125 (val), u130 (val)
            -- types: a2: table
            local v1
            local v2 = shoppingCartStore.updateCartFromPurchaseResponse(a1_2)
            local boughtItems = v2.boughtItems
            local equippableItems = v2.equippableItems
            local needDataRefeshItems = v2.needDataRefeshItems
            local v3 = nil
            local v4 = nil

            if FFlagAXMISEnableMultiShoppingUnifiedEvents then
                v3 = u153[u133]

                if v3 ~= nil then
                    v3 = table.clone(v3)
                    v3.itemId = u133
                end

                v4 = u153[u138]

                if v4 ~= nil then
                    v4 = table.clone(v4)
                    v4.itemId = u138
                end
            end

            for i, j in needDataRefeshItems do
                if a1.fetchItemData then
                    a1.fetchItemData(j.itemId, j.itemType)
                end
            end

            u15(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = u195:Format(
                        "Feature.Catalog.Title.Checkout.ItemsPurchased",
                        {count = #boughtItems}
                    ),
                    toastType = ToastType.InformationMessage,
                })
            )

            local v5 = {}

            for k, n in equippableItems do
                v1 = a2[getTryOnItemReducerKey(n.itemId, n.itemType)]

                if v1 then
                    table.insert(v5, v1)
                end
            end

            if u84 then
                u970(v5)
            end

            if not FFlagAXMISSaveWearFix then
                for m, i5 in equippableItems do
                    if a1.onRemoveItem then
                        a1.onRemoveItem(i5.itemId, i5.itemType)
                    end
                end
            end

            local v6 = {}

            if not FFlagAXMISSaveWearFix and FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup then
                avatarLastEquippedStateStore.setShouldRevertLastEquippedState(false)
            end

            if u71 then
                v6 = getEquippableAssetsFromTryOnItems(v5)
            end

            local getBundleOutfitInfoFromProvidedTryOns = a1.getBundleOutfitInfoFromProvidedTryOns
            local v7 = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else v3
            local v8 = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else v4
            local getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn = if not FFlagAXMISSaveWearFix then
                nil
            else
                a1.getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn

            u15(PurchaseItemsSuccessThunk(boughtItems, v6, u161, u120, u125, u130, v5, getBundleOutfitInfoFromProvidedTryOns, u138 ~= nil, v7, v8, getCombinedHumanoidDescriptionFromEquippedAndOutfitTryOn))

            if FFlagAXMISSaveWearFix then
                for i6, i7 in equippableItems do
                    if a1.onRemoveItem then
                        a1.onRemoveItem(i7.itemId, i7.itemType)
                    end
                end

                if FFlagAXRevertEquippedAssetsAfterLayeringTryOnMakeup then
                    avatarLastEquippedStateStore.setShouldRevertLastEquippedState(false)
                end
            end
        end,
        v28
    )

    if not FFlagAXMISWithBlackbird then
        v6 = {u9}
        u1376 = React.useCallback(
            function() -- Line: 1019; upvalues: u9 (val), AvatarScreen (upval), u207 (val)
                u9.navigate(AvatarScreen.InsufficientRobuxPrompt)

                u207.current = true
            end,
            v6
        )
    else
        v6 = {u9, u15, u41, u44, u34, u371}
        u1376 = React.useCallback(
            function()
                -- Line: 954
                -- upvalues: u34 (val), DiscountTypeEnum (upval), u44 (val), u41 (val), u371 (ref), u15 (val)
                -- upvalues: PurchasePromptLite (val), CloseCentralOverlay (upval), Promise (upval), u207 (val)
                local u15_2 = nil

                if u34 then
                    for i, j in u34 do
                        if j.discountCampaign == DiscountTypeEnum.RobloxPlusSubscription then
                            u15_2 = j
                            break
                        end
                    end
                end

                local u16 = {}

                if u15_2 then
                    table.insert(
                        u16,
                        1,
                        {
                            Type = DiscountTypeEnum.RobloxPlusSubscription,
                            AmountInRobux = u44 - u41,
                            Percent = u15_2.robuxDiscountPercentage,
                        }
                    )
                end

                if u371.discountSummaryEntriesFromOffers then
                    for k, n in u371.discountSummaryEntriesFromOffers do
                        table.insert(
                            u16,
                            {
                                Type = n.type,
                                AmountInRobux = n.amountInRobux,
                                Percent = n.percent,
                                LocalizedDiscountAttribution = n.localizedDiscountAttribution,
                            }
                        )
                    end
                end

                u15(
                    PurchasePromptLite.Thunks.OpenCentralOverlayForUnifiedPurchasePrompt({
                        productPayload = {kind = "RobuxUpsell"},
                        purchaseCallbacks = {
                            onFlowComplete = function() -- Line: 989; upvalues: u15 (upval), CloseCentralOverlay (upval)
                                u15(CloseCentralOverlay())
                            end,
                            fetchProductInfo = function()
                                -- Line: 992
                                -- upvalues: Promise (upval), u41 (upval), u371 (upval), u15_2 (ref), u44 (upval)
                                -- upvalues: u16 (val)
                                return Promise.resolve({
                                    IsForSale = true,
                                    Name = "RobuxUpsell",
                                    PriceInRobux = u41 - u371.totalSelectedOffersDiscount,
                                    SavingsSummaryOverride = if not u15_2 then nil else u371.savingsSummary,
                                    BasePriceInRobux = if not u15_2 then nil else u44,
                                    PriceDiscountDetails = if not u15_2 then nil else u16,
                                })
                            end,
                        },
                    })
                )

                u207.current = true
            end,
            v6
        )
    end

    if not FFlagAXMISWithBlackbird then
        v28 = nil
    else
        local useMemo_6 = React.useMemo
        v7 = {}
        local discountSummaryEntriesFromOffers = if not FFlagAXMISWithOffers then
            nil
        else
            u371.discountSummaryEntriesFromOffers
        local totalSelectedOffersDiscount = if not FFlagAXMISWithOffers then
            nil
        else
            u371.totalSelectedOffersDiscount
        local savingsSummary = if not FFlagAXMISWithOffers then nil else u371.savingsSummary
        v7[1] = u44
        v7[2] = u41
        v7[3] = u34
        v7[4] = discountSummaryEntriesFromOffers
        v7[5] = totalSelectedOffersDiscount
        v7[6] = savingsSummary
        v28 = useMemo_6(
            function()
                -- Line: 1027
                -- upvalues: u34 (val), DiscountTypeEnum (upval), FFlagAXMISWithOffers (upval), u371 (ref), u44 (val)
                -- upvalues: u41 (val)
                local v1 = nil

                if u34 then
                    for i, j in u34 do
                        if j.discountCampaign == DiscountTypeEnum.RobloxPlusSubscription then
                            v1 = j
                            break
                        end
                    end
                end

                if FFlagAXMISWithOffers then
                    local v2 = table.clone(u371.discountSummaryEntriesFromOffers)

                    if v1 then
                        table.insert(
                            v2,
                            1,
                            {
                                type = DiscountTypeEnum.RobloxPlusSubscription,
                                amountInRobux = u44 - u41,
                                percent = v1.robuxDiscountPercentage,
                            }
                        )
                    end

                    return {
                        itemPrice = {
                            basePriceInRobux = u44,
                            priceInRobux = math.max(u41 - u371.totalSelectedOffersDiscount, 0),
                            discounts = v2,
                        },
                        savingsSummary = u371.savingsSummary,
                    }
                end

                if v1 and u44 and u41 then
                    return {
                        itemPrice = {
                            basePriceInRobux = u44,
                            priceInRobux = u41,
                            discounts = {
                                {
                                    type = DiscountTypeEnum.RobloxPlusSubscription,
                                    amountInRobux = u44 - u41,
                                    percent = v1.robuxDiscountPercentage,
                                },
                            },
                        },
                    }
                end

                return nil
            end,
            v7
        )
    end

    local useCallback_13 = React.useCallback
    local v29 = {}
    local fetchUserRobux = a1.fetchUserRobux
    v29[1] = u811
    v29[2] = u164
    v29[3] = u13
    v29[4] = u1376
    v29[5] = fetchUserRobux
    v29[6] = u1189
    v29[7] = u23
    v29[8] = u191
    v29[9] = u9
    v29[10] = u133
    v29[11] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u138
    v29[12] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u153
    v29[13] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u115
    v29[14] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u143
    v29[15] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u148
    v29[16] = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u11
    v29[17] = PurchasePromptLite.Events.firePurchaseCompleted
    local u1817 = useCallback_13(
        function()
            -- Line: 1098
            -- upvalues: u90 (val), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), u153 (val), u133 (val)
            -- upvalues: u138 (val), u143 (val), u148 (val), u11 (val), AvatarScreenProperties (upval)
            -- upvalues: FFlagAXUnifiedEventStrictPayloads (upval), getUnifiedEventsForMIS (upval), u23 (val)
            -- upvalues: u115 (val), UnifiedEventLogEnums (upval), sendUnifiedEventsForMultiItemShopping (upval)
            -- upvalues: mutedError (upval), PurchaseItems (upval), u13 (val), u164 (val), u811 (val)
            -- upvalues: mapPurchaseItemsResponse (upval), u1189 (val), tutils (upval), PurchasePromptLite (val)
            -- upvalues: a1 (val), getIsInsufficientRobuxError (upval), u1376 (val), u9 (val), AvatarScreen (upval)
            -- upvalues: u191 (val)
            u90(true)

            if FFlagAXMISEnableMultiShoppingUnifiedEvents
                and not pcall(function()
                    -- Line: 1102
                    -- upvalues: u153 (upval), u133 (upval), u138 (upval), u143 (upval), u148 (upval), u11 (upval)
                    -- upvalues: AvatarScreenProperties (upval), FFlagAXUnifiedEventStrictPayloads (upval)
                    -- upvalues: getUnifiedEventsForMIS (upval), u23 (upval), u115 (upval), UnifiedEventLogEnums (upval)
                    -- upvalues: sendUnifiedEventsForMultiItemShopping (upval)
                    local unifiedLoggingSurface, v1
                    local v2 = u153[u133]

                    if v2 ~= nil then
                        v2 = table.clone(v2)
                        v2.itemId = u133
                    end

                    local v3 = u153[u138]

                    if v3 ~= nil then
                        v3 = table.clone(v3)
                        v3.itemId = u138
                    end

                    if v2 then
                        if u143 == nil then
                            v1 = true
                        else
                            v1 = false
                        end

                        v2.isOrganicLook = v1
                    end

                    if v3 then
                        if u148 == nil then
                            v1 = true
                        else
                            v1 = false
                        end

                        v3.isOrganicLook = v1
                    end

                    local current = u11

                    if current then
                        current = u11.current

                        if current then
                            current = u11.current.name
                        end
                    end

                    local v4 = AvatarScreenProperties[current]

                    if not v4 or not v4.analyticsData then
                        unifiedLoggingSurface = nil
                    else
                        unifiedLoggingSurface = v4.analyticsData.unifiedLoggingSurface
                    end

                    if not FFlagAXUnifiedEventStrictPayloads then
                        sendUnifiedEventsForMultiItemShopping(getUnifiedEventsForMIS(u23, u115, v2, v3, UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT), unifiedLoggingSurface)
                    else
                        local v5, v6 = getUnifiedEventsForMIS(u23, u115, v2, v3, UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT, unifiedLoggingSurface, u143, u148)
                        sendUnifiedEventsForMultiItemShopping(v5, unifiedLoggingSurface, v6)
                    end
                end) then
                mutedError("Failed to send unified events for multi-item shopping purchase attempt")
            end

            ;(((PurchaseItems({
                networkImpl = u13,
                userId = u164,
                lookId = u133,
                makeupLookId = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else u138,
                lineItems = u811(),
            })):andThen(function(a1_2)
                -- Line: 1173
                -- upvalues: mapPurchaseItemsResponse (upval), u1189 (upval), tutils (upval), u115 (upval)
                -- upvalues: PurchasePromptLite (upval), a1 (upval)
                if a1_2.isJSONValid and a1_2.responseCode == 200 then
                    local responseBody = a1_2.responseBody
                    local v1 = mapPurchaseItemsResponse(responseBody)

                    u1189(v1, tutils.deepCopy(u115))
                    PurchasePromptLite.Events.firePurchaseCompleted()

                    if a1.fetchUserRobux then
                        a1.fetchUserRobux()
                    end
                end
            end)):catch(function(a1)
                -- Line: 1189
                -- upvalues: getIsInsufficientRobuxError (upval), u1376 (upval), u9 (upval), AvatarScreen (upval)
                -- upvalues: u23 (upval), u191 (upval)
                if getIsInsufficientRobuxError(a1) then
                    u1376()
                    return
                end

                local navigate = u9.navigate
                local GenericPrompt = AvatarScreen.GenericPrompt
                local v1 = {}
                local purchaseFailedTitle = if #u23 ~= 1 then
                    u191.purchaseFailedTitlePlural
                else
                    u191.purchaseFailedTitle
                v1.titleText = purchaseFailedTitle
                v1.bodyText = u191.purchaseFailedUnknownError
                v1.buttonText = u191.purchaseFailedButton

                navigate(GenericPrompt, v1)
            end)):finally(function() -- Line: 1202; upvalues: u90 (upval)
                u90(false)
            end)
        end,
        v29
    )
    local useCallback_14 = React.useCallback
    local v30 = {}
    local totalSelectedOffersDiscount_2 = if not FFlagAXMISWithOffers then
        nil
    else
        u371.totalSelectedOffersDiscount
    v30[1] = u167
    v30[2] = u41
    v30[3] = u1817
    v30[4] = u1376
    v30[5] = totalSelectedOffersDiscount_2
    v7 = useCallback_14(
        function()
            -- Line: 1228
            -- upvalues: FFlagAXMISWithOffers (upval), u41 (val), u371 (ref), u167 (val), u1376 (val), u1817 (val)
            local v1 = if not FFlagAXMISWithOffers then
                u41
            else
                u41 - u371.totalSelectedOffersDiscount

            if u167 and u167 < v1 then
                u1376()
                return
            end

            u1817()
        end,
        v30
    )
    v29 = {
        canPurchase = v8,
        cartItems = v17,
        discounts = if not FFlagAXMISWithBlackbird then nil else u34,
        erroredItemCount = v9,
        isPurchasing = v12,
        isVisible = v2,
        hideBuyOptions = if not FFlagAXEnableExpiredUserLookCheckout then nil else v3,
        shouldShowBlackbirdUpsellBanner = if not FFlagAXMISWithBlackbird then nil else v18,
        isWearAfterPurchaseChecked = u71,
        isAddToMyAvatarsChecked = u84,
        isSaveOptionsOpen = u56,
        onCheckoutButtonActivated = v7,
        onOpenItemDetailsPage = v5,
        onRemoveItem = v4,
        onUnavailableButtonActivated = v19,
        onWearAfterPurchaseToggle = v20,
        onAddToMyAvatarsToggle = v21,
        onSaveOptionsOpenToggle = v22,
    }
    v30 = if not FFlagAXMISWithOffers then
        u41
    else
        math.max(u41 - u371.totalSelectedOffersDiscount, 0)
    v29.purchasableItemsTotalPriceInRobux = v30
    v29.purchasableItemsTotalOriginalPriceInRobux = u44
    v29.robloxSubscriptionProducts = if not FFlagAXMISWithBlackbird then nil else v13
    v29.discountSummaryProps = if not FFlagAXMISWithBlackbird then nil else v28
    v29.offersAvailable = if not FFlagAXMISWithOffers then nil else u371.offersAvailable
    v29.handleDeselectOfferId = if not FFlagAXMISWithOffers then nil else u371.handleDeselectOfferId

    return v29
end