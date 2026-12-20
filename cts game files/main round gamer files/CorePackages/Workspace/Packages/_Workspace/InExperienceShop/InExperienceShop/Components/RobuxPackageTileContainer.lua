-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.RobuxPackageTileContainer
-- Decompile time: 23.37 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local SessionService = game:GetService("SessionService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local PurchasePrompt = require(Parent.PurchasePrompt)
local Promise = require(Parent.Promise)
local View = Foundation.View
local FIntShopOwnershipFetchMaxAttempts = require(InExperienceShop.Flags.FIntShopOwnershipFetchMaxAttempts)
local FFlagEnableCategoryLoggingInShop = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local FFlagShopUseMockUserOwnsGamePass = require(InExperienceShop.Flags.FFlagShopUseMockUserOwnsGamePass)
local FFlagSkipPaymentSessionForPlainRobux = require(InExperienceShop.Flags.FFlagSkipPaymentSessionForPlainRobux)
local FFlagHideBonusInShopWhenNotClaimable = require(InExperienceShop.Flags.FFlagHideBonusInShopWhenNotClaimable)
local FFlagEnableBonusJwtInShop = require(Parent.SharedFlags).FFlagEnableBonusJwtInShop
local FFlagShopRobuxPurchaseCompletionModal = require(InExperienceShop.Flags.FFlagShopRobuxPurchaseCompletionModal)
local FFlagRefetchRobuxWidgetAfterPurchase = require(InExperienceShop.Flags.FFlagRefetchRobuxWidgetAfterPurchase)
local FFlagEnableShopRobuxBuyTelemetry = require(InExperienceShop.Flags.FFlagEnableShopRobuxBuyTelemetry)
local GetBlockRobuxTileClickInShop = require(InExperienceShop.Flags.GetBlockRobuxTileClickInShop)
local userOwnsGamePassHttp = require(InExperienceShop.Api.userOwnsGamePassHttp)
local MockUserOwnsGamePass = require(InExperienceShop.Mocks.MockUserOwnsGamePass)
local RobuxPackageTile = require(InExperienceShop.Components.RobuxPackageTile)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local toUnifiedCategoryId = require(InExperienceShop.Analytics.toUnifiedCategoryId)
local getRobuxPackageBonusPresentation = require(InExperienceShop.Utils.getRobuxPackageBonusPresentation)
local promoteBonusRobuxPackageToTopPicks = require(InExperienceShop.Api.promoteBonusRobuxPackageToTopPicks)
local redeemBonusToken = require(InExperienceShop.Api.redeemBonusToken)

require(InExperienceShop.Types)

local function isPromise(a1) -- Line: 56
    local v1 = false

    if typeof(a1) == "table" then
        v1 = typeof(a1.andThen) == "function"
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 60
    -- upvalues: React (val), SignalsReact (val), getInExperienceShopStore (val)
    -- upvalues: promoteBonusRobuxPackageToTopPicks (val), FFlagEnableBonusJwtInShop (val)
    -- upvalues: getRobuxPackageBonusPresentation (val), FFlagHideBonusInShopWhenNotClaimable (val), Parent (val)
    -- upvalues: toUnifiedCategoryId (val), FFlagEnableCategoryLoggingInShop (val), SessionService (val)
    -- upvalues: ShopDebugLogger (val), FFlagShopUseMockUserOwnsGamePass (val), MockUserOwnsGamePass (val)
    -- upvalues: userOwnsGamePassHttp (val), FIntShopOwnershipFetchMaxAttempts (val)
    -- upvalues: FFlagRefetchRobuxWidgetAfterPurchase (val), FFlagSkipPaymentSessionForPlainRobux (val)
    -- upvalues: FFlagShopRobuxPurchaseCompletionModal (val), PurchasePrompt (val)
    -- upvalues: FFlagEnableShopRobuxBuyTelemetry (val), InExperienceShop (val), redeemBonusToken (val), Promise (val)
    -- upvalues: GetBlockRobuxTileClickInShop (val), View (val), RobuxPackageTile (val)
    -- types: a1: table
    local v1
    local pkg = a1.pkg
    local u5 = React.useRef(nil)
    local u9 = SignalsReact.useSignalState(getInExperienceShopStore)
    local u13 = promoteBonusRobuxPackageToTopPicks.getBonusGamePassId(pkg)
    local v2 = nil
    local u26 = nil
    local u31 = nil
    local u36 = nil
    local u41 = nil

    if FFlagEnableBonusJwtInShop then
        local v3, v4 = React.useState(false)
        v2 = v3
        u26 = v4
        u31 = React.useRef(false)
        u36 = React.useRef(true)
        u41 = React.useRef(nil)

        React.useEffect(
            function() -- Line: 81; upvalues: u36 (ref), u41 (ref)
                u36.current = true
                return function() -- Line: 83; upvalues: u36 (upval), u41 (upval)
                    u36.current = false
                    local current = u41.current
                    u41.current = nil

                    if current ~= nil and typeof(current.cancel) == "function" then
                        current:cancel()
                    end
                end
            end,
            {}
        )
    end

    local v5 = getRobuxPackageBonusPresentation(
        pkg,
        SignalsReact.useSignalState(function(a1) -- Line: 94; upvalues: u9 (val), u13 (val)
            local v1 = u9.getOwnership(a1)

            if u13 == nil then
                return nil
            end

            return v1[u13]
        end),
        (SignalsReact.useSignalState(function(a1) -- Line: 104; upvalues: u9 (val), u13 (val)
            local v1 = u9.getBonusPromotionEligibility(a1)

            if u13 == nil then
                return nil
            end

            return v1[u13]
        end))
    )
    local mobileProductId = pkg.mobileProductId
    local productId = pkg.productId
    local paymentSessionId = a1.paymentSessionId
    local bonusJwt = if not FFlagEnableBonusJwtInShop then nil else a1.bonusJwt
    local hasBonusItem = v5.hasBonusItem

    if paymentSessionId == nil then
        v1 = false

        if bonusJwt ~= nil then
            v1 = bonusJwt ~= ""
        end
    else
        v1 = true

        if paymentSessionId == "" then
            v1 = false

            if bonusJwt ~= nil then
                v1 = bonusJwt ~= ""
            end
        end
    end

    local u85 = hasBonusItem

    if u85 then
        u85 = not FFlagHideBonusInShopWhenNotClaimable or v1
    end

    local useEffect_2 = React.useEffect
    local v6 = {}
    local id = pkg.id
    local bonusItem = pkg.bonusItem
    local categoryId = a1.categoryId
    local categoryType = a1.categoryType
    local gridPositionRow = a1.gridPositionRow
    local gridPositionColumn = a1.gridPositionColumn
    local stableCategoryId = if not FFlagEnableCategoryLoggingInShop then nil else a1.stableCategoryId
    local categoryGroup = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryGroup
    local categoryName = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryName
    v6[1] = id
    v6[2] = productId
    v6[3] = bonusItem
    v6[4] = categoryId
    v6[5] = categoryType
    v6[6] = gridPositionRow
    v6[7] = gridPositionColumn
    v6[8] = stableCategoryId
    v6[9] = categoryGroup
    v6[10] = categoryName

    useEffect_2(
        function()
            -- Line: 128
            -- upvalues: Parent (upval), pkg (val), productId (val), toUnifiedCategoryId (upval), a1 (val)
            -- upvalues: FFlagEnableCategoryLoggingInShop (upval), u5 (val), SessionService (upval)
            task.defer(function()
                -- Line: 129
                -- upvalues: Parent (upval), pkg (upval), productId (upval), toUnifiedCategoryId (upval), a1 (upval)
                -- upvalues: FFlagEnableCategoryLoggingInShop (upval), u5 (upval), SessionService (upval)
                local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
                local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
                local MarketplaceUnifiedItemType = AvatarExperienceAnalytics.UnifiedEventLogEnums.MarketplaceUnifiedItemType
                local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceAnalytics.Flags.FFlagAXUnifiedEventStrictPayloads
                local v1 = pkg.bonusItem ~= nil
                local v2 = {universeId = game.GameId}
                v2.itemId = if not FFlagAXUnifiedEventStrictPayloads then
                    if productId == nil then pkg.id else productId
                else
                    tostring(if productId == nil then pkg.id else productId)
                local ROBUX_WITH_BONUS = if not v1 then
                    MarketplaceUnifiedItemType.ROBUX
                else
                    MarketplaceUnifiedItemType.ROBUX_WITH_BONUS
                v2.itemType = ROBUX_WITH_BONUS
                local categoryId = if not FFlagAXUnifiedEventStrictPayloads then
                    a1.categoryId
                else
                    toUnifiedCategoryId(a1.categoryId)
                v2.categoryId = categoryId
                v2.categoryType = a1.categoryType
                v2.gridPositionRow = a1.gridPositionRow
                v2.gridPositionColumn = a1.gridPositionColumn
                v2.stableCategoryId = if not FFlagEnableCategoryLoggingInShop then
                    nil
                else
                    a1.stableCategoryId
                v2.categoryGroup = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryGroup
                v2.categoryName = if not FFlagEnableCategoryLoggingInShop then nil else a1.categoryName

                addUnifiedEventLogging(
                    u5,
                    v2,
                    {sessionTagName = SessionService:GetSessionTag("level2a")}
                )
            end)
        end,
        v6
    )

    v6 = {u13, u9}
    local u182 = React.useCallback(
        function()
            -- Line: 182
            -- upvalues: u13 (val), ShopDebugLogger (upval), FFlagShopUseMockUserOwnsGamePass (upval)
            -- upvalues: MockUserOwnsGamePass (upval), userOwnsGamePassHttp (upval), u9 (val)
            -- upvalues: FIntShopOwnershipFetchMaxAttempts (upval), FFlagRefetchRobuxWidgetAfterPurchase (upval)
            -- upvalues: FFlagSkipPaymentSessionForPlainRobux (upval)
            if u13 == nil then
                ShopDebugLogger.log("refreshBonusOwnership: skip poll, no bonus game pass")
            else
                ShopDebugLogger.logLazy(function() -- Line: 184; upvalues: u13 (upval)
                    return "refreshBonusOwnership: polling bonusGamePassId=" .. u13
                end)

                u9.pollGamePassOwnership(u13, FIntShopOwnershipFetchMaxAttempts, if not FFlagShopUseMockUserOwnsGamePass then userOwnsGamePassHttp else MockUserOwnsGamePass, true)
            end

            if FFlagRefetchRobuxWidgetAfterPurchase then
                if u13 ~= nil or not FFlagSkipPaymentSessionForPlainRobux then
                    u9.refreshRobuxWidgetsAfterPurchase()
                end
            end
        end,
        v6
    )
    local useCallback_2 = React.useCallback
    local v7 = {u13, mobileProductId, pkg.robuxAmount, u9}
    local u201 = useCallback_2(
        function()
            -- Line: 209
            -- upvalues: mobileProductId (val), ShopDebugLogger (upval), FFlagRefetchRobuxWidgetAfterPurchase (upval)
            -- upvalues: FFlagShopRobuxPurchaseCompletionModal (upval), u13 (val), u9 (val), pkg (val)
            if mobileProductId ~= nil and mobileProductId ~= "" then
                if not FFlagRefetchRobuxWidgetAfterPurchase
                    and not FFlagShopRobuxPurchaseCompletionModal
                    and u13 == nil then
                    ShopDebugLogger.log("onNativePurchaseLaunched: skip, no bonus game pass")
                    return
                end

                ShopDebugLogger.logLazy(function() -- Line: 222; upvalues: u13 (upval), mobileProductId (upval)
                    return "onNativePurchaseLaunched: recording bonusGamePassId="
                        .. (tostring(u13)) .. " storeSku=" .. mobileProductId
                end)

                if FFlagShopRobuxPurchaseCompletionModal then
                    u9.bonusGamePassIdForNativePurchase(u13, mobileProductId, pkg.robuxAmount)
                    return
                end

                u9.bonusGamePassIdForNativePurchase(u13, mobileProductId)

                return
            end

            ShopDebugLogger.log("onNativePurchaseLaunched: skip, no store SKU")
        end,
        v7
    )
    local useCallback_3 = React.useCallback
    local v8 = {
        mobileProductId,
        productId,
        paymentSessionId,
        bonusJwt,
        u182,
        u201,
        hasBonusItem,
        u13,
        u9,
        a1.shopPageType,
    }
    v6 = useCallback_3(
        function()
            -- Line: 236
            -- upvalues: PurchasePrompt (upval), ShopDebugLogger (upval), FFlagEnableBonusJwtInShop (upval), u31 (ref)
            -- upvalues: FFlagEnableShopRobuxBuyTelemetry (upval), u5 (val), InExperienceShop (upval), a1 (val)
            -- upvalues: paymentSessionId (val), FFlagSkipPaymentSessionForPlainRobux (upval), hasBonusItem (val)
            -- upvalues: mobileProductId (val), productId (val), u13 (val), u182 (val), u201 (val), bonusJwt (val)
            -- upvalues: FFlagRefetchRobuxWidgetAfterPurchase (upval), redeemBonusToken (upval), Promise (upval)
            -- upvalues: u9 (val), u41 (ref), u26 (ref), u36 (ref)
            local launchRobuxPackagePurchase = PurchasePrompt.launchRobuxPackagePurchase

            if launchRobuxPackagePurchase == nil then
                ShopDebugLogger.log("onBuyActivated: skip, launchRobuxPackagePurchase missing")
                return
            end

            if FFlagEnableBonusJwtInShop and u31.current then
                return
            end

            if FFlagEnableShopRobuxBuyTelemetry and u5.current ~= nil then
                require(InExperienceShop.Analytics.sendRobuxBuyClickUnifiedEvent)(u5.current, a1.shopPageType)
            end

            local v1 = paymentSessionId

            if FFlagSkipPaymentSessionForPlainRobux and not hasBonusItem then
                v1 = ""
            end

            ShopDebugLogger.logLazy(function()
                -- Line: 257
                -- upvalues: mobileProductId (upval), productId (upval), u13 (upval)
                return "onBuyActivated: launch mobileProductId="
                    .. (tostring(mobileProductId))
                        .. " productId="
                            .. (tostring(productId)) .. " bonusGamePassId=" .. tostring(u13)
            end)

            local v2 = {
                mobileProductId = mobileProductId or "",
                productId = productId,
                paymentSessionId = v1,
                onWebViewClosed = u182,
                onNativePurchaseLaunched = u201,
            }

            if not FFlagEnableBonusJwtInShop then
                launchRobuxPackagePurchase(v2)
                return
            end

            v2.bonusJwt = if not FFlagSkipPaymentSessionForPlainRobux then
                bonusJwt
            else
                if hasBonusItem then bonusJwt else ""

            if not FFlagRefetchRobuxWidgetAfterPurchase then
                v2.redeemBonusToken = redeemBonusToken
            else
                function v2.redeemBonusToken(a1, a2)
                    -- Line: 282
                    -- upvalues: redeemBonusToken (upval), Promise (upval), ShopDebugLogger (upval), u9 (upval)
                    -- types: a1: string, a2: number
                    return (redeemBonusToken(a1, a2)):catch(function(a1)
                        -- Line: 283
                        -- upvalues: Promise (upval), ShopDebugLogger (upval), u9 (upval)
                        if typeof(a1) == "table" and a1.kind == "BadRequest" then
                            ShopDebugLogger.log("redeemBonusToken: HTTP 400, refreshing Robux widgets")

                            local v1 = u9.refreshRobuxWidgetsAfterPurchase()
                            local v2 = false

                            if typeof(v1) == "table" then
                                v2 = typeof(v1.andThen) == "function"
                            end

                            return (if not v2 then Promise.resolve() else v1):andThen(function()
                                -- Line: 293
                                -- upvalues: Promise (upval), a1 (val)
                                return Promise.reject(a1)
                            end)
                        end

                        return Promise.reject(a1)
                    end)
                end
            end

            local v3 = launchRobuxPackagePurchase(v2)
            local v4 = false

            if typeof(v3) == "table" then
                v4 = typeof(v3.andThen) == "function"
            end

            if not v4 then
                return
            end

            u31.current = true
            u41.current = v3

            u26(true)

            ;(v3:catch(function(a1) -- Line: 323; upvalues: ShopDebugLogger (upval)
                ShopDebugLogger.logLazy(function() -- Line: 324; upvalues: a1 (val)
                    local v1 = if typeof(a1) ~= "table" then
                        tostring(a1)
                    else
                        tostring(a1.message)
                    return "RobuxPackageTile: purchase launch failed err=" .. v1
                end)
            end)):finally(function() -- Line: 314; upvalues: u31 (upval), u41 (upval), u36 (upval), u26 (upval)
                u31.current = false
                u41.current = nil

                if u36.current then
                    u26(false)
                end
            end)
        end,
        v8
    )
    local bonusItemDetails = pkg.bonusItemDetails
    local onBonusItemActivated = a1.onBonusItemActivated

    return (React.createElement(
        View,
        {tag = "fill size-full-0", LayoutOrder = a1.LayoutOrder, ref = u5},
        {
            Tile = React.createElement(
                RobuxPackageTile,
                {
                    robuxAmount = pkg.robuxAmount,
                    currencyAmountStr = pkg.currencyAmountStr,
                    robuxImage = pkg.robuxImage,
                    hasBonusItem = u85,
                    bonusItemThumbnail = v5.bonusItemThumbnail,
                    onTileActivated = React.useCallback(
                        function()
                            -- Line: 347
                            -- upvalues: GetBlockRobuxTileClickInShop (upval), u85 (val), bonusItemDetails (val)
                            -- upvalues: onBonusItemActivated (val)
                            if GetBlockRobuxTileClickInShop() then
                                return
                            end

                            if u85 and bonusItemDetails ~= nil and onBonusItemActivated ~= nil then
                                local itemType = bonusItemDetails.itemType

                                if itemType == nil then
                                    return
                                end

                                onBonusItemActivated(bonusItemDetails.id, itemType)
                            end
                        end,
                        {u85, bonusItemDetails, onBonusItemActivated}
                    ),
                    onBuyActivated = v6,
                    isBuyLoading = if not FFlagEnableBonusJwtInShop then nil else v2,
                    isPrimaryRobuxPackage = pkg.isPrimaryRobuxPackage == true,
                    mediaHeightScale = a1.mediaHeightScale,
                }
            ),
        }
    ))
end)