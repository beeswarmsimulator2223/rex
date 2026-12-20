-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.InspectAvatarSheetContainer
-- Decompile time: 65.59 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local UserLib = require(Parent.UserLib)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Constants_2 = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local useAvatarBackgroundFromWrapper = require(ProfilePlatform.Hooks.useAvatarBackgroundFromWrapper)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useMarketplaceAnalyticsContext = require(ProfilePlatform.Hooks.useMarketplaceAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileCardWidth = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagSocialEnableProfileInspectAndBuyAnalytics = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyAnalytics
local FFlagProfileInspectAvatarBackground = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarBackground)
local FFlagProfileUnifiedPurchaseLogging = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local GetInspectAvatarHeroStore = if not FFlagProfileInspectAvatarSlideIn then
    nil
else
    require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)
local useInspectAvatarSlideIn = if not FFlagProfileInspectAvatarSlideIn then
    nil
else
    require(script.Parent.SlideIn.useInspectAvatarSlideIn)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)

require(Parent.EditProfileBackground)

local useInspectAvatarData = require(script.Parent.useInspectAvatarData)
local InspectAvatarUtils = require(script.Parent.InspectAvatarUtils)
local InspectAvatarSheet = require(script.Parent.InspectAvatarSheet)

require(script.Parent.SpinnableAvatarViewport.Types)
require(ProfilePlatform.Common.Types)
require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)

local isItemPurchasable = InspectAvatarUtils.isItemPurchasable
local getPriceStatus = InspectAvatarUtils.getPriceStatus
local PriceStatusEnum = InspectAvatarUtils.PriceStatusEnum
local u149 = {pin = "InspectAvatarPin", callout = "InspectAvatarCallout"}

local function isFullyOnScreen(a1) -- Line: 73; types: a1: userdata
    local v1 = a1:FindFirstAncestorWhichIsA("LayerCollector")

    if not v1 then
        return false
    end

    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize_2 = a1.AbsoluteSize
    local AbsoluteSize = v1.AbsoluteSize
    local v2 = false

    if 0 < AbsoluteSize_2.X then
        v2 = false

        if 0 < AbsoluteSize_2.Y then
            v2 = false

            if 0 <= AbsolutePosition.X then
                v2 = false

                if 0 <= AbsolutePosition.Y then
                    v2 = false

                    if AbsolutePosition.X + AbsoluteSize_2.X <= AbsoluteSize.X then
                        v2 = AbsolutePosition.Y + AbsoluteSize_2.Y <= AbsoluteSize.Y
                    end
                end
            end
        end
    end

    return v2
end

return function(a1)
    -- Line: 87
    -- upvalues: useProfileWrapperContext (val), useProfileAnalyticsContext (val), useMarketplaceAnalyticsContext (val)
    -- upvalues: RobloxAppHooks (val), useProfileFormFactor (val), Enums (val), useSelector (val)
    -- upvalues: useProfileCardWidth (val), useProfileJsonComponent (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: Constants (val), Constants_2 (val), FFlagProfileInspectAvatarBackground (val)
    -- upvalues: useAvatarBackgroundFromWrapper (val), useInspectAvatarData (val), React (val), isItemPurchasable (val)
    -- upvalues: Dash (val), FFlagProfileInspectAvatarSpin (val), InspectAvatarUtils (val)
    -- upvalues: FFlagProfileUnifiedPurchaseLogging (val), getPriceStatus (val), PriceStatusEnum (val)
    -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (val), EventNames (val)
    -- upvalues: FFlagProfileInspectAvatarSlideIn (val), useProfileScrollContext (val), GetInspectAvatarHeroStore (val)
    -- upvalues: isFullyOnScreen (val), Foundation (val), useInspectAvatarSlideIn (val), u149 (val)
    -- upvalues: InspectAvatarSheet (val)
    -- types: a1: table
    local u165, v1, v2, v3
    local u2 = useProfileWrapperContext()
    local u4 = useProfileAnalyticsContext()
    local u6 = useMarketplaceAnalyticsContext()
    local u9 = RobloxAppHooks.useLocalRobuxBalance()
    local v4 = useProfileFormFactor()
    local v5 = v4.formFactor == Enums.ProfileFormFactor.Wide
    local profileId = u2.profileId
    local v6 = useSelector(function(a1) -- Line: 97
        return a1.TopBar.statusBarHeight
    end)
    local v7 = useProfileCardWidth()
    local v8 = if not v5 then math.floor(v7 * 0.75) else 400
    local v9 = useProfileJsonComponent(Enums.Components.UserProfileHeader)
    local username = v9.names and v9.names.username or ""
    local v10 = getRbxthumbWithTypeSizeAndOptions(profileId, Constants.RbxthumbTypes.Avatar, Constants_2.AVATAR_THUMBNAIL_SIZE)
    local v11 = nil

    if FFlagProfileInspectAvatarBackground then
        v11 = useAvatarBackgroundFromWrapper()
    end

    local u69 = useInspectAvatarData(
        useProfileJsonComponent(Enums.Components.CurrentlyWearing).assets or {}
    )
    local displayItems = u69.displayItems
    local u74, u75 = React.useState({})
    local u79 = React.useRef({})
    local v12 = {displayItems}

    React.useEffect(
        function()
            -- Line: 130
            -- upvalues: displayItems (val), isItemPurchasable (upval), u79 (val), u75 (val), Dash (upval)
            local id

            if #displayItems == 0 then
                return
            end

            local u2 = {}
            local v1 = false

            for i, j in displayItems do
                id = j.id

                if isItemPurchasable(j) and not u79.current[id] then
                    u79.current[id] = true
                    u2[id] = true
                    v1 = true
                end
            end

            if not v1 then
                return
            end

            u75(function(a1) -- Line: 147; upvalues: Dash (upval), u2 (val)
                return Dash.join(a1, u2)
            end)
        end,
        v12
    )

    local v13 = React.useCallback(
        function(a1) -- Line: 152; upvalues: u75 (val), Dash (upval); types: a1: string
            u75(function(a1_2) -- Line: 153; upvalues: Dash (upval), a1 (val)
                local join = Dash.join
                local v1 = {}
                v1[a1] = not a1_2[a1]

                return join(a1_2, v1)
            end)
        end,
        {}
    )
    local v14 = {displayItems, u74}
    local u97 = React.useMemo(
        function()
            -- Line: 159
            -- upvalues: FFlagProfileInspectAvatarSpin (upval), displayItems (val), u74 (val)
            -- upvalues: InspectAvatarUtils (upval), FFlagProfileUnifiedPurchaseLogging (upval)
            -- upvalues: isItemPurchasable (upval), getPriceStatus (upval), PriceStatusEnum (upval), Enums (upval)
            local id, v1, v2, v3

            if FFlagProfileInspectAvatarSpin then
                v1 = {}

                for m, i5 in displayItems do
                    if i5.id and u74[i5.id] then
                        table.insert(v1, i5)
                    end
                end

                return InspectAvatarUtils.buildPurchaseRequest(v1, FFlagProfileUnifiedPurchaseLogging)
            end

            v1 = {}
            local v4 = 0
            local v5 = 0
            local v6 = {}
            local v7 = {}
            local v8 = {}
            local v9 = if not FFlagProfileUnifiedPurchaseLogging then nil else {}
            local v10 = {}
            local v11 = nil
            local v12 = nil

            for i, j in displayItems, v11, v12 do
                if j.id then
                    id = j.id

                    if u74[id] and isItemPurchasable(j) then
                        v2 = InspectAvatarUtils.getEffectivePrice(j)
                        table.insert(
                            v1,
                            {
                                collectibleProductId = getPriceStatus(j) == PriceStatusEnum.PurchaseFromResale
                                    and j.collectibleItemDetails
                                        and j.collectibleItemDetails.collectibleLowestAvailableResaleProductId
                                    or j.collectibleProductId,
                                agreedPriceRobux = v2,
                            }
                        )

                        v4 = v4 + v2
                        v5 = v5 + 1

                        table.insert(v7, id)

                        if FFlagProfileUnifiedPurchaseLogging and v9 then
                            table.insert(
                                v9,
                                {
                                    itemId = id,
                                    itemType = j.itemType,
                                    itemSubType = tonumber(j.itemSubType),
                                    priceInRobux = v2,
                                }
                            )
                        end

                        if j.itemType == Enums.ItemTypes.Bundle then
                            table.insert(v8, id)
                        end

                        v3 = #j.bundleAssetIds

                        if not (v3 > 0) then
                            v3 = tonumber(j.id)

                            if v3 and not v10[v3] then
                                v10[v3] = true
                                table.insert(v6, v3)
                            end
                        else
                            for k, n in j.bundleAssetIds do
                                if not v10[n] then
                                    v10[n] = true
                                    table.insert(v6, n)
                                end
                            end
                        end
                    end
                end
            end

            return {
                lineItems = v1,
                totalPrice = v4,
                count = v5,
                purchasedWearIds = v6,
                purchasedItemIds = v7,
                purchasedBundleIds = v8,
                purchasedItems = v9,
            }
        end,
        v14
    )
    local v15 = {displayItems}
    local u103 = React.useMemo(
        function() -- Line: 237; upvalues: displayItems (val)
            local v1, v2, v3, v4
            local v5 = {}
            local v6 = nil
            local v7 = nil

            for i, j in displayItems, v6, v7 do
                v3 = tonumber(j.id)
                v4 = tonumber(j.itemSubType)

                if v3 and v4 then
                    v5[v3] = v4
                end

                if j.assetsInBundle then
                    for k, n in j.assetsInBundle do
                        v1 = tonumber(n.id)
                        v2 = tonumber(n.assetType)

                        if v1 and v2 then
                            v5[v1] = v2
                        end
                    end
                end
            end

            return v5
        end,
        v15
    )

    if not FFlagProfileInspectAvatarSpin then
        u165 = nil
    else
        local useCallback_2 = React.useCallback
        v1 = {}
        local localUserId = u69.localUserId
        local navigation = a1.navigation
        local profileSessionId = if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
            nil
        else
            u2.profileSessionId
        v1[1] = localUserId
        v1[2] = navigation
        v1[3] = u103
        v1[4] = u9
        v1[5] = if not FFlagSocialEnableProfileInspectAndBuyAnalytics then nil else u4
        v1[6] = profileSessionId
        u165 = useCallback_2(
            function(a1_2, a2, a3)
                -- Line: 260
                -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), u4 (val), EventNames (upval)
                -- upvalues: u2 (val), u9 (val), a1 (val), Enums (upval), u69 (val)
                -- upvalues: FFlagProfileUnifiedPurchaseLogging (upval), u103 (val)
                -- types: a2: string, a3: table
                if FFlagSocialEnableProfileInspectAndBuyAnalytics then
                    u4.fireAnalyticsEvent(
                        EventNames.InspectAvatarBuyClicked,
                        {
                            profileSessionId = u2.profileSessionId,
                            itemIds = table.concat(a1_2.purchasedItemIds, ","),
                            totalPrice = a1_2.totalPrice,
                            source = a2,
                        }
                    )
                end

                if u9 ~= nil and u9 < a1_2.totalPrice then
                    a1.navigation.navigate(
                        Enums.Screens.InsufficientRobuxDialog,
                        {totalPrice = a1_2.totalPrice, robuxBalance = u9}
                    )
                    return
                end

                a1.navigation.navigate(
                    Enums.Screens.PurchaseConfirmationModal,
                    {
                        totalPrice = a1_2.totalPrice,
                        itemCount = a1_2.count,
                        purchasableLineItems = a1_2.lineItems,
                        userId = u69.localUserId,
                        purchasedWearIds = a1_2.purchasedWearIds,
                        ownedAssetIds = a3,
                        purchasedItemIds = a1_2.purchasedItemIds,
                        purchasedBundleIds = a1_2.purchasedBundleIds,
                        purchasedItems = if not FFlagProfileUnifiedPurchaseLogging then nil else a1_2.purchasedItems,
                        wearTypeMap = u103,
                        robuxBalance = u9,
                        source = a2,
                    }
                )
            end,
            v1
        )
    end

    local useCallback_3 = React.useCallback
    local v16 = {}
    local localUserId_2 = u69.localUserId
    local ownedAssetIds = u69.ownedAssetIds
    local navigation_2 = a1.navigation
    local profileSessionId_2 = if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
        nil
    else
        u2.profileSessionId
    v16[1] = u97
    v16[2] = localUserId_2
    v16[3] = ownedAssetIds
    v16[4] = navigation_2
    v16[5] = u103
    v16[6] = u9
    v16[7] = if not FFlagSocialEnableProfileInspectAndBuyAnalytics then nil else u4
    v16[8] = profileSessionId_2
    v16[9] = if not FFlagProfileInspectAvatarSpin then nil else u165
    v15 = useCallback_3(
        function()
            -- Line: 305
            -- upvalues: u97 (val), u69 (val), FFlagProfileInspectAvatarSpin (upval), u165 (val)
            -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), u4 (val), EventNames (upval), u2 (val)
            -- upvalues: u9 (val), a1 (val), Enums (upval), FFlagProfileUnifiedPurchaseLogging (upval), u103 (val)
            if #u97.lineItems ~= 0 and u69.localUserId then
                if FFlagProfileInspectAvatarSpin then
                    u165(u97, "buyAll", u69.ownedAssetIds)
                    return
                end

                if FFlagSocialEnableProfileInspectAndBuyAnalytics then
                    u4.fireAnalyticsEvent(
                        EventNames.InspectAvatarBuyClicked,
                        {
                            profileSessionId = u2.profileSessionId,
                            itemIds = table.concat(u97.purchasedItemIds, ","),
                            totalPrice = u97.totalPrice,
                        }
                    )
                end

                if u9 ~= nil and u9 < u97.totalPrice then
                    a1.navigation.navigate(
                        Enums.Screens.InsufficientRobuxDialog,
                        {totalPrice = u97.totalPrice, robuxBalance = u9}
                    )
                    return
                end

                a1.navigation.navigate(
                    Enums.Screens.PurchaseConfirmationModal,
                    {
                        totalPrice = u97.totalPrice,
                        itemCount = u97.count,
                        purchasableLineItems = u97.lineItems,
                        userId = u69.localUserId,
                        purchasedWearIds = u97.purchasedWearIds,
                        ownedAssetIds = u69.ownedAssetIds,
                        purchasedItemIds = u97.purchasedItemIds,
                        purchasedBundleIds = u97.purchasedBundleIds,
                        purchasedItems = if not FFlagProfileUnifiedPurchaseLogging then nil else u97.purchasedItems,
                        wearTypeMap = u103,
                        robuxBalance = u9,
                    }
                )
            end
        end,
        v16
    )

    if not FFlagProfileInspectAvatarSpin then
        v1 = nil
    else
        local useCallback_4 = React.useCallback
        local v17 = {displayItems, u69.localUserId, u69.isLoading, u165}
        v1 = useCallback_4(
            function(a1)
                -- Line: 359
                -- upvalues: u69 (val), displayItems (val), InspectAvatarUtils (upval)
                -- upvalues: FFlagProfileUnifiedPurchaseLogging (upval), u165 (val)
                -- types: a1: string
                if u69.localUserId and not u69.isLoading then
                    local v1 = nil

                    for i, j in displayItems do
                        if j.id == a1 then
                            v1 = j
                            break
                        end
                    end

                    if not v1 then
                        return
                    end

                    local v2 = InspectAvatarUtils.buildPurchaseRequest(
                        {v1},
                        FFlagProfileUnifiedPurchaseLogging
                    )

                    if v2.count == 0 then
                        return
                    end

                    u165(
                        v2,
                        "callout",
                        {}
                    )
                end
            end,
            v17
        )
    end

    local useCallback_5 = React.useCallback
    local v18 = {a1.navigation}
    v16 = useCallback_5(
        function() -- Line: 383; upvalues: a1 (val)
            a1.navigation.pop()
        end,
        v18
    )
    local u294 = if not FFlagProfileInspectAvatarSlideIn then
        nil
    else
        v4.formFactor == Enums.ProfileFormFactor.PeekView
    local isPeekViewFullyOpen = if not FFlagProfileInspectAvatarSlideIn then
        nil
    else
        useProfileScrollContext().isPeekViewFullyOpen
    local v19 = if not FFlagProfileInspectAvatarSlideIn then
        nil
    else
        React.useState(function()
            -- Line: 398
            -- upvalues: GetInspectAvatarHeroStore (upval), profileId (val), u294 (val), isPeekViewFullyOpen (val)
            -- upvalues: isFullyOnScreen (upval)
            local v1 = (GetInspectAvatarHeroStore(false).getScenes(false))[tostring(profileId)]

            if not v1 then
                return nil
            end

            if not u294 then
                return v1
            end

            if isPeekViewFullyOpen and isFullyOnScreen(v1.viewportFrame) then
                return v1
            end

            return nil
        end)
    local v20 = if not FFlagProfileInspectAvatarSlideIn then
        nil
    else
        Foundation.Hooks.usePreferences().reducedMotion == true
    local v21 = if not FFlagProfileInspectAvatarSlideIn then
        nil
    else
        useInspectAvatarSlideIn({
            scene = v19,
            userId = tostring(profileId),
            onClosed = v16,
            reducedMotion = v20,
            keepScroll = u294,
        })
    local v22 = FFlagProfileInspectAvatarSlideIn and v19 ~= nil
    local useCallback_6 = React.useCallback
    local v23 = {a1.navigation, u2.navigateTo}
    local v24 = useCallback_6(
        function() -- Line: 420; upvalues: a1 (val), u2 (val)
            a1.navigation.pop()

            task.defer(function() -- Line: 422; upvalues: u2 (upval)
                u2.navigateTo.previousView(false)
            end)
        end,
        v23
    )
    local useCallback_7 = React.useCallback
    local v25 = {
        u2.navigateTo.itemOrBundleDetails,
        u2.externalAnalytics.catalogAnalytics,
        u4,
        u6,
    }
    local u431 = useCallback_7(
        function(a1, a2, a3, a4)
            -- Line: 428
            -- upvalues: u2 (val), u4 (val), EventNames (upval), FFlagProfileInspectAvatarSpin (upval), u149 (upval)
            -- upvalues: u6 (val)
            -- types: a1: string, a2: string, a3: number?
            u2.navigateTo.itemOrBundleDetails(a1, a2)

            u4.fireAnalyticsEvent(
                EventNames.CatalogItemOpened,
                {
                    btnContext = FFlagProfileInspectAvatarSpin and a4 and u149[a4] or "InspectAvatar",
                    btnUnitId = tostring(a1),
                    btnSortPosition = tostring(a3),
                }
            )

            u2.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(u6, a1, a2, "InspectAvatar", a3)
        end,
        v25
    )
    local u437 = if not FFlagProfileInspectAvatarSpin then nil else React.useRef(false)

    if not FFlagProfileInspectAvatarSpin then
        v25 = nil
    else
        local useCallback_8 = React.useCallback
        v2 = {u4, u2.profileSessionId}
        v25 = useCallback_8(
            function()
                -- Line: 455
                -- upvalues: u437 (val), FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), u4 (val)
                -- upvalues: EventNames (upval), u2 (val)
                if u437.current then
                    return
                end

                u437.current = true

                if FFlagSocialEnableProfileInspectAndBuyAnalytics then
                    u4.fireAnalyticsEvent(
                        EventNames.InspectAvatarSpinStarted,
                        {profileSessionId = u2.profileSessionId}
                    )
                end
            end,
            v2
        )
    end

    local u455 = if not FFlagProfileInspectAvatarSpin then nil else React.useRef(nil)

    if not FFlagProfileInspectAvatarSpin then
        v2 = nil
    else
        local useCallback_9 = React.useCallback
        v3 = {u4, u2.profileSessionId}
        v2 = useCallback_9(
            function(a1)
                -- Line: 472
                -- upvalues: InspectAvatarUtils (upval), u455 (val)
                -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), u4 (val), EventNames (upval)
                -- upvalues: u2 (val)
                -- types: a1: table
                local v1 = {}
                local v2 = {}

                for i, j in a1 do
                    table.insert(v1, j.id)
                    table.insert(v2, (tostring((InspectAvatarUtils.getEffectivePrice(j)))))
                end

                local v3 = table.clone(v1)
                table.sort(v3)

                local v4 = table.concat(v3, ",")

                if v4 == u455.current then
                    return
                end

                u455.current = v4

                if FFlagSocialEnableProfileInspectAndBuyAnalytics then
                    u4.fireAnalyticsEvent(
                        EventNames.InspectAvatarCalloutsShown,
                        {
                            profileSessionId = u2.profileSessionId,
                            itemIds = table.concat(v1, ","),
                            prices = table.concat(v2, ","),
                            count = #v1,
                        }
                    )
                end
            end,
            v3
        )
    end

    local u475 = if not FFlagProfileInspectAvatarSpin then nil else React.useRef(nil)

    if not FFlagProfileInspectAvatarSpin then
        v3 = nil
    else
        local v26 = {u431}
        v3 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 501
                -- upvalues: u475 (val), u431 (val)
                -- types: a1: string, a2: string, a3: number?
                local current = u475.current

                if current and current.focusItem(a1) then
                    return
                end

                u431(a1, a2, a3)
            end,
            v26
        )
    end

    local createElement = React.createElement
    local v27 = {
        displayItems = displayItems,
        selectedItems = u74,
        isLoading = u69.isLoading,
        username = username,
        profileId = profileId,
        avatarThumbnail = v10,
    }
    v27.avatarBackgroundImage = if not FFlagProfileInspectAvatarBackground then nil else v11
    v27.avatarViewportHeight = v8
    v27.cardWidth = v7
    v27.topOffset = if not v5 then v6 else 0
    v27.purchaseSummary = {totalPrice = u97.totalPrice, count = u97.count}
    v27.onToggleItem = v13
    v27.onBuyAll = v15
    v27.onClose = if not FFlagProfileInspectAvatarSlideIn then
        v16
    else
        if not v22 then v16 else v21.requestClose
    v27.onDismiss = v24
    v27.openItemDetails = u431
    v27.onBuyItem = if not FFlagProfileInspectAvatarSpin then nil else v1
    v27.slideIn = if not FFlagProfileInspectAvatarSlideIn then nil else if not v22 then nil else v21
    v27.openRowItem = if not FFlagProfileInspectAvatarSpin then nil else v3
    v27.spinControllerRef = if not FFlagProfileInspectAvatarSpin then nil else u475
    v27.onSpinStarted = if not FFlagProfileInspectAvatarSpin then nil else v25
    v27.onCalloutsShown = if not FFlagProfileInspectAvatarSpin then nil else v2

    return createElement(InspectAvatarSheet, v27)
end