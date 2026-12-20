-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ItemDetails.useItemDetailsViewModel
-- Decompile time: 10.14 ms

local v1
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SharedFlags = require(Parent.SharedFlags)
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local FFlagEnableFreeTrialTopBarChip = require(InExperienceShop.Flags.FFlagEnableFreeTrialTopBarChip)
local FFlagEnableGamePassTrialUnifiedLogging = require(InExperienceShop.Flags.FFlagEnableGamePassTrialUnifiedLogging)
local initiateShopItemPurchase = require(InExperienceShop.initiateShopItemPurchase)
local FFlagCategoryLoggingInShopPurchase = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local formatUpdatedDate = require(InExperienceShop.Utils.formatUpdatedDate)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local Constants = require(InExperienceShop.Constants)
local ShopPageType = require(InExperienceShop.Analytics.Constants).ShopPageType
local useGamePassTrialRedemption = require(InExperienceShop.Hooks.useGamePassTrialRedemption)
local useShopReportOverflow = require(InExperienceShop.Hooks.useShopReportOverflow)

require(InExperienceShop.Types)
require(script.Parent.ItemDetailsView)

local u75 = {product = "Feature.DeveloperProducts.Label.Product"}

local function findSectionForItem(a1, a2, a3) -- Line: 46; types: a1: table, a2: string
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        for k, n in j.items do
            if n.id == v3 and n.itemType == v4 then
                return j
            end
        end
    end

    return nil
end

local function categoryLabelForType(a1, a2) -- Line: 61; types: a2: string
    if a1 == "GamePass" then
        return "Game pass"
    end

    return a2
end

return function(a1)
    -- Line: 68
    -- upvalues: useLocalization (val), u75 (val), SignalsReact (val), getInExperienceShopStore (val)
    -- upvalues: FFlagCategoryLoggingInShopPurchase (val), FFlagLuaAppEnableGamePassFreeTrials (val), React (val)
    -- upvalues: findSectionForItem (val), ShopPageType (val), FFlagEnableGamePassTrialUnifiedLogging (val)
    -- upvalues: initiateShopItemPurchase (val), useGamePassTrialRedemption (val), FFlagEnableFreeTrialTopBarChip (val)
    -- upvalues: InExperienceShop (val), SharedFlags (val), AbuseVector (val), useShopReportOverflow (val)
    -- upvalues: formatUpdatedDate (val), Constants (val)
    -- types: a1: table
    local u150, v1
    local item = a1.item
    local v2 = useLocalization(u75)
    local u8 = SignalsReact.useSignalState(getInExperienceShopStore)
    local u15 = nil

    if FFlagCategoryLoggingInShopPurchase then
        u15 = SignalsReact.useSignalState(u8.getSections)
    end

    local u21 = SignalsReact.useSignalState(function(a1) -- Line: 83; upvalues: u8 (val), item (val)
        return (u8.getOwnership(a1))[item.id]
    end)
    local u25 = SignalsReact.useSignalState(function(a1)
        -- Line: 87
        -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (upval), item (val), u8 (val)
        if FFlagLuaAppEnableGamePassFreeTrials and item.itemType == "GamePass" then
            return u8.getTrialAvailabilities(a1).available[item.id] == true
        end

        u8.getOwnership(a1)

        return false
    end)
    local useEffect = React.useEffect
    local v3 = {item.id, item.itemType, u8.fetchGamePassOwnership}

    useEffect(
        function() -- Line: 100; upvalues: item (val), u8 (val)
            if item.itemType == "GamePass" then
                u8.fetchGamePassOwnership(item.id)
            end
        end,
        v3
    )

    local isOwned = if u21 == nil then item.isOwned else u21
    local useMemo = React.useMemo
    local v4 = {
        item.id,
        item.itemType,
        u15,
        if not FFlagEnableGamePassTrialUnifiedLogging then nil else u25,
        if not FFlagEnableGamePassTrialUnifiedLogging then nil else isOwned,
    }
    local u70 = useMemo(
        function()
            -- Line: 112
            -- upvalues: FFlagCategoryLoggingInShopPurchase (upval), u15 (ref), findSectionForItem (upval), item (val)
            -- upvalues: ShopPageType (upval), FFlagEnableGamePassTrialUnifiedLogging (upval), u25 (val), isOwned (val)
            local v1
            local v2 = nil

            if FFlagCategoryLoggingInShopPurchase and u15 ~= nil then
                v1 = findSectionForItem(u15, item.id, item.itemType)

                if v1 ~= nil then
                    v2 = {
                        categoryGroup = v1.categoryGroup,
                        categoryPosition = v1.id,
                        categoryName = v1.name,
                        stableCategoryId = v1.stableCategoryId,
                    }
                end
            end

            v1 = {}
            v1.shopPageType = if not ShopPageType then nil else ShopPageType.Category
            v1.categoryLocation = v2
            v1.trialStatus = if not FFlagEnableGamePassTrialUnifiedLogging then
                nil
            else
                if item.itemType ~= "GamePass" then
                    nil
                else
                    if not u25 then "unavailable" else if isOwned == true then "unavailable" else "available"

            return v1
        end,
        v4
    )
    local useCallback = React.useCallback
    local v5 = {item.id, item.itemType, u70}
    v3 = useCallback(
        function() -- Line: 142; upvalues: u70 (val), initiateShopItemPurchase (upval), item (val)
            local categoryLocation = u70.categoryLocation

            if categoryLocation ~= nil then
                initiateShopItemPurchase(item.id, item.itemType, u70.shopPageType, categoryLocation)
                return
            end

            initiateShopItemPurchase(item.id, item.itemType, u70.shopPageType)
        end,
        v5
    )
    v4 = useGamePassTrialRedemption(item.id, u70, if not FFlagEnableFreeTrialTopBarChip then nil else item.thumbnail)

    if FFlagEnableGamePassTrialUnifiedLogging then
        local u96 = React.useRef(nil)
        local useEffect_2 = React.useEffect
        v1 = {item.id, item.itemType, u25, u21, u70}

        useEffect_2(
            function()
                -- Line: 160
                -- upvalues: item (val), u25 (val), u21 (val), u96 (val), InExperienceShop (upval), u70 (val)
                if item.itemType == "GamePass" and u25 and u21 == false then
                    if u96.current == item.id then
                        return
                    end

                    u96.current = item.id
                    local sendGamePassTrialUnifiedEvent = require(InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent)

                    sendGamePassTrialUnifiedEvent.send({
                        action = sendGamePassTrialUnifiedEvent.impressionAction,
                        elementName = sendGamePassTrialUnifiedEvent.trialElement,
                        itemId = item.id,
                        shopPageType = u70.shopPageType,
                        trialStatus = u70.trialStatus,
                    })
                end
            end,
            v1
        )
    end

    local FFlagEnableReportingFlowForExperienceShop = SharedFlags.FFlagEnableReportingFlowForExperienceShop
    local useCallback_2 = React.useCallback
    v1 = {item.id, item.itemType}
    local v6 = useShopReportOverflow.useShopReportOverflow({
        isReportingEnabled = FFlagEnableReportingFlowForExperienceShop,
        buildReportSession = useCallback_2(
            function() -- Line: 183; upvalues: item (val), AbuseVector (upval)
                if item.itemType == "GamePass" then
                    return {abuseVector = AbuseVector.GamePass, targetId = item.id}
                end

                return {abuseVector = AbuseVector.DeveloperProduct, targetId = item.id}
            end,
            v1
        ),
    })
    local useMemo_2 = React.useMemo
    local v7 = {item.updated}
    v1 = useMemo_2(
        function() -- Line: 201; upvalues: formatUpdatedDate (upval), item (val)
            return formatUpdatedDate(item.updated)
        end,
        v7
    )
    local itemType_2 = item.itemType
    local product = v2.product
    local v8 = if itemType_2 ~= "GamePass" then product else "Game pass"
    v7, u150 = React.useState(false)
    local v9 = React.useCallback(
        function(a1) -- Line: 209; upvalues: Constants (upval), u150 (val); types: a1: userdata
            local X = a1.AbsoluteSize.X

            if X <= 0 then
                return
            end

            local u7 = X < Constants.COMPACT_BREAKPOINT_WIDTH
            u150(function(a1) -- Line: 215; upvalues: u7 (val)
                if a1 == u7 then
                    return a1
                end

                return u7
            end)
        end,
        {}
    )

    return {
        itemId = item.id,
        name = item.name,
        thumbnail = item.thumbnail,
        price = item.price,
        isOwned = isOwned,
        showTry = u25,
        isActionLoading = v4.isActionLoading,
        isActionDisabled = v4.isActionDisabled,
        isBuyDisabled = a1.disableBuy == true,
        description = item.description,
        creator = item.creator,
        categoryLabel = v8,
        updated = v1,
        isCompact = v7,
        isOverflowMenuOpen = v6.isOverflowMenuOpen,
        isReportingEnabled = v6.isReportingEnabled,
        reportSession = v6.reportSession,
        onClose = a1.onClose,
        onBuyActivated = v3,
        onTryActivated = v4.onTryActivated,
        onOverflowActivated = v6.onOverflowActivated,
        onOverflowMenuClosed = v6.onOverflowMenuClosed,
        onMenuItemActivated = v6.onMenuItemActivated,
        onReportClose = v6.onReportClose,
        onAbsoluteSizeChanged = v9,
    }
end