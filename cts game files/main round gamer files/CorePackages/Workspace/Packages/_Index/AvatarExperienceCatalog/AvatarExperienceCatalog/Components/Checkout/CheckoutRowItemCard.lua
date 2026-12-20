-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutRowItemCard
-- Decompile time: 23.06 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local CatalogRowItemCard = AvatarExperienceCommon.Components.CatalogItemCard.CatalogRowItemCard
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local tutils = require(Parent.tutils)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)

local PurchaseItemsErrorStatusMap = require(AvatarExperienceCatalog.Enums.PurchaseItemsErrorStatusMap)
local Constants_2 = require(AvatarExperienceCatalog.Constants)
local useCheckoutRowItemCardViewModel = require(script.Parent.useCheckoutRowItemCardViewModel)
local AvatarExperienceGifting = require(Parent.AvatarExperienceGifting)
local AvatarItemGiftEntryPoint = AvatarExperienceGifting.Components.AvatarItemGiftEntryPoint
local useAvatarItemGiftEligibility = AvatarExperienceGifting.Hooks.useAvatarItemGiftEligibility
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXGifting = AvatarExperienceFlags.FFlagAXGifting
local FFlagAXDurablesForMIS = AvatarExperienceFlags.FFlagAXDurablesForMIS
local FFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option
local FFlagAXMISSmallUIChanges = AvatarExperienceFlags.FFlagAXMISSmallUIChanges
local FFlagAXMISWithOffers = AvatarExperienceFlags.FFlagAXMISWithOffers
local AvatarExperienceTimedOptions = require(Parent.AvatarExperienceTimedOptions)
local WearTimeSelectedOptionInList = AvatarExperienceTimedOptions.WearTimeSelectedOptionInList
local WearTimeOptionButton = AvatarExperienceTimedOptions.WearTimeOptionButton
local Constants = AvatarExperienceCommon.Constants
local ASSET_TYPE_LOCALIZED = Constants_2.ASSET_TYPE_LOCALIZED
local BUNDLE_TYPE_LOCALIZED = Constants_2.BUNDLE_TYPE_LOCALIZED
local OFFERS_LOCALIZED = Constants_2.OFFERS_LOCALIZED
local u71 = {}
u71[(tostring(PurchaseItemsErrorStatusMap.SOLD_OUT))] = "Feature.Catalog.Label.Checkout.SoldOut"
u71[(tostring(PurchaseItemsErrorStatusMap.ALREADY_OWNED))] = "Feature.Catalog.Label.Owned"
u71[(tostring(PurchaseItemsErrorStatusMap.EXPERIENCE_LINK))] = "Feature.Catalog.Label.Checkout.InExperienceOnly"
u71[(tostring(PurchaseItemsErrorStatusMap.QUANTITY_LIMIT_EXCEEDED))] = "Feature.Catalog.Label.Checkout.LimitReached"
u71[(tostring(PurchaseItemsErrorStatusMap.NOT_AVAILABLE_FOR_PURCHASER))] = "Feature.Catalog.Label.Checkout.Unavailable"
u71[(tostring(PurchaseItemsErrorStatusMap.NOT_FOR_SALE))] = "Feature.Catalog.Label.Checkout.OffSale"
u71[(tostring(PurchaseItemsErrorStatusMap.PURCHASER_IS_SELLER))] = "Feature.Catalog.Label.Checkout.Unavailable"
u71[(tostring(PurchaseItemsErrorStatusMap.PURCHASE_PLACE_INVALID))] = "Feature.Catalog.Label.Checkout.InExperienceOnly"
u71[(tostring(PurchaseItemsErrorStatusMap.PRICE_MISMATCH))] = "Feature.Catalog.Label.Checkout.PriceChanged"
u71.Unvailable = "Feature.Catalog.Label.Checkout.Unavailable"

local function hasAssetTypeLocalizedString(a1, a2)
    -- Line: 55
    -- upvalues: ASSET_TYPE_LOCALIZED (val)
    -- types: a1: string, a2: string
    local v1 = false

    if a1 == Enum.AvatarItemType.Asset.Name then
        v1 = ASSET_TYPE_LOCALIZED[tostring(a2)] ~= nil
    end

    return v1
end

local function hasBundleTypeLocalizedString(a1, a2)
    -- Line: 59
    -- upvalues: BUNDLE_TYPE_LOCALIZED (val)
    -- types: a1: string, a2: string
    local v1 = false

    if a1 == Enum.AvatarItemType.Bundle.Name then
        v1 = BUNDLE_TYPE_LOCALIZED[tostring(a2)] ~= nil
    end

    return v1
end

local function getThumbnailType(a1) -- Line: 63; types: a1: string
    if a1 == Enum.AvatarItemType.Bundle.Name then
        return "BundleThumbnail"
    end

    return "Asset"
end

return React.memo(
    function(a1)
        -- Line: 80
        -- upvalues: Foundation (val), FFlagAXDurablesForMIS (val), useCheckoutRowItemCardViewModel (val)
        -- upvalues: FFlagAXDurables2Option (val), useLocalization (val), ASSET_TYPE_LOCALIZED (val)
        -- upvalues: BUNDLE_TYPE_LOCALIZED (val), u71 (val), OFFERS_LOCALIZED (val), React (val)
        -- upvalues: FFlagAXMISWithOffers (val), PurchaseItemsErrorStatusMap (val), WearTimeOptionButton (val)
        -- upvalues: FFlagAXGifting (val), Constants (val), useAvatarItemGiftEligibility (val)
        -- upvalues: AvatarItemGiftEntryPoint (val), CatalogRowItemCard (val), ItemCardThumbnail (val)
        -- upvalues: FFlagAXMISSmallUIChanges (val), WearTimeSelectedOptionInList (val)
        local v1, v2
        local u4 = Foundation.Hooks.useTokens()
        local thumbnailSize = a1.thumbnailSize or u4.Size.Size_2100
        local selectedTimedOptionPrice = nil
        local setSelectedTimedOptionPrice = nil
        local showOfferPillTooltip = nil

        if FFlagAXDurablesForMIS then
            local v3 = useCheckoutRowItemCardViewModel(a1)
            selectedTimedOptionPrice = v3.selectedTimedOptionPrice
            setSelectedTimedOptionPrice = v3.setSelectedTimedOptionPrice
            showOfferPillTooltip = if not FFlagAXDurables2Option then nil else v3.showOfferPillTooltip
        end

        local u23 = useLocalization(ASSET_TYPE_LOCALIZED)
        local u26 = useLocalization(BUNDLE_TYPE_LOCALIZED)
        local u29 = useLocalization(u71)
        local v4 = useLocalization(OFFERS_LOCALIZED)
        local v5 = if a1.itemType ~= Enum.AvatarItemType.Bundle.Name then
            "Asset"
        else
            "BundleThumbnail"
        local useMemo = React.useMemo
        local v6 = {u23, u26, a1.itemType, a1.itemSubType}
        local v7 = useMemo(
            function()
                -- Line: 102
                -- upvalues: a1 (val), ASSET_TYPE_LOCALIZED (upval), u23 (val), BUNDLE_TYPE_LOCALIZED (upval), u26 (val)
                local itemType = a1.itemType
                local itemSubType = a1.itemSubType
                local v1 = false

                if itemType == Enum.AvatarItemType.Asset.Name then
                    v1 = ASSET_TYPE_LOCALIZED[tostring(itemSubType)] ~= nil
                end

                if v1 then
                    return u23[tostring(itemSubType)]
                end

                v1 = false

                if itemType == Enum.AvatarItemType.Bundle.Name then
                    v1 = BUNDLE_TYPE_LOCALIZED[tostring(itemSubType)] ~= nil
                end

                if v1 then
                    return u26[tostring(itemSubType)]
                end

                return ""
            end,
            v6
        )
        local useMemo_2 = React.useMemo
        local v8 = {}
        local priceInRobux = a1.priceInRobux
        local status = a1.status
        local priceMismatchMetadata = a1.priceMismatchMetadata
        local discountInformation = a1.discountInformation
        local priceInRobuxDiscountedByOffers = if not FFlagAXMISWithOffers then
            nil
        else
            a1.priceInRobuxDiscountedByOffers
        v8[1] = priceInRobux
        v8[2] = status
        v8[3] = priceMismatchMetadata
        v8[4] = u29
        v8[5] = u4
        v8[6] = discountInformation
        v8[7] = priceInRobuxDiscountedByOffers
        local v9 = useMemo_2(
            function()
                -- Line: 115
                -- upvalues: a1 (val), FFlagAXMISWithOffers (upval), PurchaseItemsErrorStatusMap (upval), u4 (val)
                -- upvalues: u29 (val), u71 (upval)
                local v1
                local v2 = {}

                if a1.status == nil then
                    v1 = {
                        type = "price",
                        price = a1.priceInRobux,
                        priceInRobuxDiscountedByOffers = if not FFlagAXMISWithOffers then nil else a1.priceInRobuxDiscountedByOffers,
                    }
                    table.insert(v2, v1)

                    if not a1.discountInformation then
                        return v2
                    end

                    if not FFlagAXMISWithOffers then
                        table.insert(
                            v2,
                            {
                                type = "price",
                                strikethrough = true,
                                isOriginalPrice = true,
                                price = a1.discountInformation.originalPrice,
                                shouldShowOriginalPrice = if not FFlagAXMISWithOffers then
                                    nil
                                else
                                    a1.priceInRobuxDiscountedByOffers ~= nil,
                            }
                        )
                        return v2
                    end

                    if FFlagAXMISWithOffers
                        and a1.discountInformation.totalDiscountAmount
                        and 0 < a1.discountInformation.totalDiscountAmount then
                        v1 = {
                            type = "price",
                            strikethrough = true,
                            isOriginalPrice = true,
                            price = a1.discountInformation.originalPrice,
                        }
                        v1.shouldShowOriginalPrice = if not FFlagAXMISWithOffers then
                            nil
                        else
                            a1.priceInRobuxDiscountedByOffers ~= nil

                        table.insert(v2, v1)

                        return v2
                    end

                    return v2
                end

                if a1.status == PurchaseItemsErrorStatusMap.PRICE_MISMATCH then
                    if not a1.priceMismatchMetadata then
                        table.insert(
                            v2,
                            {
                                type = "text",
                                text = u29[tostring(PurchaseItemsErrorStatusMap.PRICE_MISMATCH)],
                            }
                        )
                        return v2
                    end

                    table.insert(
                        v2,
                        {
                            type = "price",
                            price = a1.priceInRobux,
                            priceInRobuxDiscountedByOffers = if not FFlagAXMISWithOffers then nil else a1.priceInRobuxDiscountedByOffers,
                            colorStyle = u4.Color.System.Warning,
                        }
                    )

                    if FFlagAXMISWithOffers and a1.priceInRobuxDiscountedByOffers then
                        return v2
                    end

                    table.insert(
                        v2,
                        {
                            type = "price",
                            strikethrough = true,
                            price = a1.priceMismatchMetadata.oldPriceInRobux,
                        }
                    )

                    return v2
                end

                if a1.status == PurchaseItemsErrorStatusMap.ALREADY_OWNED then
                    table.insert(
                        v2,
                        {
                            type = "text",
                            text = u29[tostring(PurchaseItemsErrorStatusMap.ALREADY_OWNED)],
                        }
                    )
                    return v2
                end

                if a1.status == PurchaseItemsErrorStatusMap.QUANTITY_LIMIT_EXCEEDED then
                    table.insert(
                        v2,
                        {
                            type = "text",
                            text = u29[tostring(PurchaseItemsErrorStatusMap.QUANTITY_LIMIT_EXCEEDED)],
                        }
                    )
                    return v2
                end

                v1 = {type = "text"}
                local Unvailable = if not u71[tostring(a1.status)] then
                    u29.Unvailable
                else
                    u29[tostring(a1.status)]
                v1.text = Unvailable
                v1.colorStyle = u4.Color.System.Warning

                table.insert(v2, v1)

                return v2
            end,
            v8
        )
        v6 = nil

        if FFlagAXDurables2Option then
            local useMemo_3 = React.useMemo
            v1 = {
                a1.timedOptions,
                a1.onTimedOptionPriceChanged,
                a1.selectedTimedOptionIndexInReducer,
                setSelectedTimedOptionPrice,
            }
            v8 = useMemo_3(
                function()
                    -- Line: 205
                    -- upvalues: a1 (val), React (upval), Foundation (upval), WearTimeOptionButton (upval)
                    -- upvalues: setSelectedTimedOptionPrice (ref)
                    local v1 = {}

                    if a1.timedOptions then
                        local View, createElement, createElement_2, v2, v3, v4, v5, v6
                        local v7 = nil
                        local v8 = nil

                        for i, j in a1.timedOptions, v7, v8 do
                            if j.days == 3 or j.days == 0 then
                                v5 = ("Option%*"):format(i)
                                createElement = React.createElement
                                View = Foundation.View
                                v6 = {
                                    tag = "fill auto-y padding-top-small",
                                    LayoutOrder = #a1.timedOptions - i + 1,
                                }
                                v2 = {}
                                createElement_2 = React.createElement
                                v3 = {isFullWidth = true}
                                v4 = {
                                    days = j.days,
                                    price = j.price,
                                    discountInformation = j.discountInformation,
                                }
                                v4.selected = if not a1.selectedTimedOptionIndexInReducer then
                                    j.selected
                                else
                                    i == a1.selectedTimedOptionIndexInReducer
                                v4.priceInRobuxDiscountedByOffers = a1.priceInRobuxDiscountedByOffers
                                v3.option = v4

                                function v3.onActivated()
                                    -- Line: 225
                                    -- upvalues: a1 (upval), i (val), setSelectedTimedOptionPrice (upval)
                                    local v1 = a1.timedOptions[i]

                                    if v1 then
                                        if setSelectedTimedOptionPrice then
                                            setSelectedTimedOptionPrice(v1.price)
                                        end

                                        if a1.onTimedOptionPriceChanged then
                                            local days = if v1.days ~= 0 then v1.days else nil
                                            a1.onTimedOptionPriceChanged(v1.price, days)
                                        end
                                    end
                                end

                                v2.Button = createElement_2(WearTimeOptionButton, v3)
                                v1[v5] = (createElement(View, v6, v2))
                            end
                        end
                    end

                    return v1
                end,
                v1
            )
            v6 = React.createElement(
                Foundation.View,
                {tag = "row gap-medium align-y-center size-full-0 auto-y", LayoutOrder = 2},
                v8
            )
        end

        local collectibleItemId = if not FFlagAXGifting then
            nil
        else
            if a1.itemId == Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
                nil
            else
                a1.collectibleItemId
        v1 = if not (if not FFlagAXGifting then
            false
        else
            useAvatarItemGiftEligibility(collectibleItemId).areItemsGiftable) then
            nil
        else
            React.createElement(
                AvatarItemGiftEntryPoint,
                {isCircular = true, LayoutOrder = 1, collectibleItemId = a1.collectibleItemId}
            )
        local createElement_2 = React.createElement
        local View = Foundation.View
        local v10 = {
            tag = if not FFlagAXDurables2Option then
                "auto-y row size-full-0 gap-small"
            else
                "auto-y col size-full-0 gap-xxsmall",
            LayoutOrder = a1.LayoutOrder,
        }
        v10.testId = ("CheckoutRowItemCard-%*"):format(a1.itemId)
        local v11 = {}

        if FFlagAXDurables2Option then
            v2 = nil
        else
            v2 = React.createElement(
                Foundation.View,
                {tag = "auto-xy fill", LayoutOrder = 1},
                {
                    CatalogRowItemCard = React.createElement(
                        CatalogRowItemCard,
                        {
                            title = a1.name,
                            presentationSlot = React.createElement(
                                ItemCardThumbnail,
                                {
                                    url = ("rbxthumb://type=%*&id=%*&w=150&h=150"):format(v5, a1.itemId),
                                }
                            ),
                            onActivated = a1.onActivated,
                            creator = if not FFlagAXMISSmallUIChanges then
                                {name = a1.creatorName, verified = a1.creatorVerified}
                            else
                                nil,
                            priceLineContent = v9,
                            itemType = a1.itemRestriction,
                            itemSubType = v7,
                            timedOptions = if not FFlagAXDurablesForMIS then nil else a1.timedOptions,
                            expirationTime = if not FFlagAXDurablesForMIS then nil else a1.expirationTime,
                            isOwned = if not FFlagAXDurablesForMIS then nil else a1.isOwned,
                            onTimedOptionPriceChanged = if not FFlagAXDurablesForMIS then nil else a1.onTimedOptionPriceChanged,
                            selectedTimedOptionPrice = if not FFlagAXDurablesForMIS then nil else selectedTimedOptionPrice,
                            setSelectedTimedOptionPrice = if not FFlagAXDurablesForMIS then nil else setSelectedTimedOptionPrice,
                            selectedTimedOptionIndexInReducer = if not FFlagAXDurablesForMIS then nil else a1.selectedTimedOptionIndexInReducer,
                            wearTimeSelectedOptionInList = if not FFlagAXDurablesForMIS then nil else WearTimeSelectedOptionInList,
                            headerSize = UDim2.fromOffset(thumbnailSize, thumbnailSize),
                            footerSize = UDim2.fromScale(0, 1),
                            footerAutomaticSize = Enum.AutomaticSize.XY,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            offersLocalized = v4,
                            offerApplied = a1.offerApplied,
                        }
                    ),
                }
            )
        end

        v11.RowItemCardContainer = v2

        if FFlagAXDurables2Option then
            v2 = nil
        else
            local createElement_6 = React.createElement
            local View_3 = Foundation.View
            local v12 = {GiftButton = if not FFlagAXGifting then nil else v1}
            v12.RemoveButton = if not a1.onRemove then
                nil
            else
                React.createElement(
                    Foundation.IconButton,
                    {
                        icon = "x",
                        isCircular = true,
                        variant = Foundation.Enums.ButtonVariant.Standard,
                        onActivated = a1.onRemove,
                        LayoutOrder = if not FFlagAXGifting then nil else 2,
                    }
                )
            v2 = createElement_6(
                View_3,
                {
                    LayoutOrder = 2,
                    tag = if not FFlagAXGifting then
                        "auto-xy anchor-top-right self-center"
                    else
                        {["row self-center gap-small anchor-top-right auto-xy"] = true},
                },
                v12
            )
        end

        v11.RightSlot = v2

        if not FFlagAXDurables2Option then
            v2 = nil
        else
            v2 = React.createElement(
                Foundation.View,
                {tag = "auto-y row size-full-0 gap-small", LayoutOrder = 1},
                {
                    RowItemCardContainer = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy fill", LayoutOrder = 1},
                        {
                            CatalogRowItemCard = React.createElement(
                                CatalogRowItemCard,
                                {
                                    hideTimedOptionSelections = true,
                                    title = a1.name,
                                    presentationSlot = React.createElement(
                                        ItemCardThumbnail,
                                        {
                                            url = ("rbxthumb://type=%*&id=%*&w=150&h=150"):format(v5, a1.itemId),
                                        }
                                    ),
                                    onActivated = a1.onActivated,
                                    onRemove = a1.onRemove,
                                    giftButton = if not FFlagAXGifting then nil else v1,
                                    creator = if not FFlagAXMISSmallUIChanges then
                                        {
                                            name = a1.creatorName,
                                            verified = a1.creatorVerified,
                                        }
                                    else
                                        nil,
                                    priceLineContent = v9,
                                    itemStatusInCheckout = a1.status,
                                    itemType = a1.itemRestriction,
                                    itemSubType = v7,
                                    timedOptions = if not FFlagAXDurablesForMIS then nil else a1.timedOptions,
                                    expirationTime = if not FFlagAXDurablesForMIS then nil else a1.expirationTime,
                                    isOwned = if not FFlagAXDurablesForMIS then nil else a1.isOwned,
                                    onTimedOptionPriceChanged = if not FFlagAXDurablesForMIS then nil else a1.onTimedOptionPriceChanged,
                                    selectedTimedOptionPrice = if not FFlagAXDurablesForMIS then nil else selectedTimedOptionPrice,
                                    setSelectedTimedOptionPrice = if not FFlagAXDurablesForMIS then nil else setSelectedTimedOptionPrice,
                                    selectedTimedOptionIndexInReducer = if not FFlagAXDurablesForMIS then
                                        nil
                                    else
                                        a1.selectedTimedOptionIndexInReducer,
                                    wearTimeSelectedOptionInList = if not FFlagAXDurablesForMIS then nil else WearTimeSelectedOptionInList,
                                    headerSize = UDim2.fromOffset(thumbnailSize, thumbnailSize),
                                    footerSize = UDim2.fromScale(0, 1),
                                    footerAutomaticSize = Enum.AutomaticSize.XY,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                    offersLocalized = v4,
                                    showOfferPillTooltip = showOfferPillTooltip,
                                    offerApplied = a1.offerApplied,
                                }
                            ),
                        }
                    ),
                }
            )
        end

        v11.ItemRow = v2
        v11.OptionsButtonsView = if not FFlagAXDurables2Option then
            nil
        else
            if not a1.isOwned then v6 else if a1.expirationTime == nil then nil else v6
        v11.OptionsButtonsDivider = if not FFlagAXDurables2Option then
            nil
        else
            React.createElement(
                Foundation.View,
                {tag = "col size-full-0 auto-y padding-y-medium", LayoutOrder = 3},
                {Divider = React.createElement(Foundation.Divider)}
            )

        return (createElement_2(View, v10, v11))
    end,
    tutils.deepEqual
)