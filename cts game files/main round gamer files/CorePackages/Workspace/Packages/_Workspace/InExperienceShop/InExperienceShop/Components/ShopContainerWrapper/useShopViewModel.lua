-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopContainerWrapper.useShopViewModel
-- Decompile time: 27.62 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SignalsReact = require(Parent.SignalsReact)
local isSideSheetEnabled = require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local Constants = require(InExperienceShop.Constants)
local SharedFlags = require(Parent.SharedFlags)
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local useShopReportOverflow = require(InExperienceShop.Hooks.useShopReportOverflow)

require(InExperienceShop.Types)

local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local FFlagCloseShopOnTrialRedemption = require(InExperienceShop.Flags.FFlagCloseShopOnTrialRedemption)
local FFlagShopRobuxPurchaseCompletionModal = require(InExperienceShop.Flags.FFlagShopRobuxPurchaseCompletionModal)
local FFlagEnableContentPersonalizationForExperienceShop = require(InExperienceShop.Flags.FFlagEnableContentPersonalizationForExperienceShop)
local formatPrice = require(InExperienceShop.Utils.formatPrice)
local shopItemSelection = require(InExperienceShop.Utils.shopItemSelection)
local resolveItemForSelection = shopItemSelection.resolveItemForSelection
local useShopOfferChip = require(InExperienceShop.Hooks.useShopOfferChip)
local InExperienceOffers = require(Parent.InExperienceOffers)
local FFlagHideHeaderForBuyRobuxInExperienceShop = SharedFlags.FFlagHideHeaderForBuyRobuxInExperienceShop
local u76 = {homeLabel = "CommonUI.Features.Label.Home"}

require(script.Parent.ShopView)

local function isQueryValid(a1) -- Line: 53; upvalues: Constants (val); types: a1: string
    local v1
    _, v1 = string.gsub(a1, " ", "")

    return Constants.SEARCH_MIN_LENGTH <= #a1 - v1
end

local u83 = nil

function u83(a1, a2) -- Line: 446; types: a1: table, a2: table
    local v1 = {}

    for i, j in a2 do
        v1[j.id] = true
    end

    local v2 = #a2 > 0
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for k, n in a1, v4, v5 do
        if v1[n.id] or v2 then
            table.insert(v3, n)
        end
    end

    return {categories = v3, sections = a2}
end

return function(a1)
    -- Line: 73
    -- upvalues: useTokens (val), useLocalization (val), u76 (val), SignalsReact (val), getInExperienceShopStore (val)
    -- upvalues: FFlagShopRobuxPurchaseCompletionModal (val), React (val), formatPrice (val)
    -- upvalues: FFlagCloseShopOnTrialRedemption (val), u83 (ref), isSideSheetEnabled (val)
    -- upvalues: FFlagHideHeaderForBuyRobuxInExperienceShop (val), resolveItemForSelection (val)
    -- upvalues: shopItemSelection (val), Constants (val), SharedFlags (val)
    -- upvalues: FFlagEnableContentPersonalizationForExperienceShop (val), Parent (val), AbuseVector (val)
    -- upvalues: useShopReportOverflow (val), useShopOfferChip (val), InExperienceOffers (val)
    -- types: a1: table
    local u124, u242, v1
    local v2 = useTokens()
    local v3 = useLocalization(u76)
    local u9 = SignalsReact.useSignalState(getInExperienceShopStore)
    local u13 = SignalsReact.useSignalState(u9.getCategories)
    local u17 = SignalsReact.useSignalState(u9.getSections)
    local v4 = SignalsReact.useSignalState(u9.getItemsPerRow)
    local u25 = SignalsReact.useSignalState(u9.getShouldOpenToRobuxTab)
    local v5 = SignalsReact.useSignalState(u9.getOpenedFromBuyRobux)
    local v6 = nil

    if FFlagShopRobuxPurchaseCompletionModal then
        local u35 = SignalsReact.useSignalState(u9.getPurchasedRobuxAmount)
        local v7 = {u35, u9}

        React.useEffect(
            function() -- Line: 85; upvalues: u35 (val), u9 (val)
                if u35 == nil then
                    return nil
                end

                return function() -- Line: 89; upvalues: u9 (upval), u35 (upval)
                    if (u9.getPurchasedRobuxAmount(false)) == u35 then
                        u9.dismissRobuxPurchaseSuccess()
                    end
                end
            end,
            v7
        )

        local v8 = useLocalization({
            bodyText = if u35 == nil then
                nil
            else
                {
                    "Feature.InExperienceShop.Message.RobuxPurchaseSuccess",
                    ROBUX_AMOUNT = formatPrice(u35),
                },
        })

        if u35 ~= nil then
            v6 = {bodyText = v8.bodyText, onClose = u9.dismissRobuxPurchaseSuccess}
        end
    end

    if FFlagCloseShopOnTrialRedemption then
        local u66 = SignalsReact.useSignalState(u9.getTrialRedeemSuccessCount)
        local u70 = SignalsReact.useSignalState(u9.getNotificationFreeTrialTopBarChip)
        local u74 = React.useRef(u66)
        local useEffect_2 = React.useEffect
        local v9 = {u66, u70, a1.toggleWindow}

        useEffect_2(
            function() -- Line: 123; upvalues: u74 (val), u66 (val), u70 (val), a1 (val)
                local current = u74.current
                u74.current = u66

                if current < u66 and u70 then
                    a1.toggleWindow()
                end
            end,
            v9
        )
    end

    local v10 = {u13, u17}
    local u97 = React.useMemo(
        function() -- Line: 134; upvalues: u83 (upval), u13 (val), u17 (val)
            return u83(u13, u17)
        end,
        v10
    )
    local homeLabel = v3.homeLabel
    local useMemo_2 = React.useMemo
    local v11 = {u97.categories, homeLabel}
    v10 = useMemo_2(
        function() -- Line: 142; upvalues: u97 (val), homeLabel (val)
            local name, v1
            local v2 = table.create(#u97.categories)
            local v3 = nil
            local v4 = nil

            for i, j in u97.categories, v3, v4 do
                name = if j.id ~= "home" then j.name else homeLabel
                v1 = {id = j.id, text = name}
                v2[i] = v1
            end

            return v2
        end,
        v11
    )
    local useCallback = React.useCallback
    local v12 = {u97.categories}
    local u116 = useCallback(
        function() -- Line: 152; upvalues: isSideSheetEnabled (upval), u97 (val)
            if not isSideSheetEnabled then
                return nil
            end

            for i, j in u97.categories do
                if j.name == "Robux" then
                    return j.id
                end
            end

            return nil
        end,
        v12
    )
    v11, u124 = React.useState(function()
        -- Line: 166
        -- upvalues: isSideSheetEnabled (upval), u25 (val), u116 (ref), u97 (val)
        if isSideSheetEnabled and u25 then
            local v1 = u116()

            if v1 ~= nil then
                return v1
            end
        end

        if #u97.categories > 0 then
            return u97.categories[1].id
        end

        return ""
    end)
    local u128, u129 = React.useState(function() -- Line: 179
        return nil
    end)
    local u133, u134 = React.useState(function() -- Line: 182
        return nil
    end)
    local useEffect_3 = React.useEffect
    local v13 = {u97.categories}

    useEffect_3(
        function() -- Line: 185; upvalues: u97 (val), u124 (val)
            local categories = u97.categories

            if #categories == 0 then
                return
            end

            u124(function(a1) -- Line: 190; upvalues: categories (val)
                for i, j in categories do
                    if j.id == a1 then
                        return a1
                    end
                end

                return categories[1].id
            end)
        end,
        v13
    )

    local useEffect_4 = React.useEffect
    v13 = {u116, u97.categories, u25, u9.setShouldOpenToRobuxTab}

    useEffect_4(
        function()
            -- Line: 202
            -- upvalues: isSideSheetEnabled (upval), u25 (val), u97 (val), u9 (val), u116 (ref), u124 (val)
            if isSideSheetEnabled and u25 then
                local v1 = #u97.categories

                if v1 > 0 then
                    u9.setShouldOpenToRobuxTab(false)

                    v1 = u116()

                    if v1 ~= nil then
                        u124(v1)
                    end
                end
            end
        end,
        v13
    )

    local v14 = false

    if FFlagHideHeaderForBuyRobuxInExperienceShop then
        local useMemo_3 = React.useMemo
        v1 = {u97.categories}
        v14 = useMemo_3(
            function() -- Line: 218; upvalues: u97 (val)
                if #u97.categories ~= 2 then
                    return false
                end

                local v1 = false
                local v2 = false

                for i, j in u97.categories do
                    if j.name == "CommonUI.Features.Label.Home" then
                        v1 = true
                    elseif j.name == "Robux" then
                        v2 = true
                    end
                end

                return v1 and v2
            end,
            v1
        )
        local useEffect_5 = React.useEffect
        v1 = {u9.setOpenedFromBuyRobux}

        useEffect_5(
            function() -- Line: 234; upvalues: u9 (val)
                return function() -- Line: 235; upvalues: u9 (upval)
                    u9.setOpenedFromBuyRobux(false)
                end
            end,
            v1
        )
    end

    local useEffect_6 = React.useEffect
    v1 = {u97.sections, u128, u133}

    useEffect_6(
        function()
            -- Line: 243
            -- upvalues: u128 (val), u133 (val), resolveItemForSelection (upval), u97 (val), u129 (val), u134 (val)
            if u128 ~= nil and u133 ~= nil then
                if resolveItemForSelection(u97.sections, u128, u133) == nil then
                    u129(nil)
                    u134(nil)
                end
            end
        end,
        v1
    )

    local useMemo_4 = React.useMemo
    v1 = {u97.sections, u128, u133}
    local v15 = useMemo_4(
        function() -- Line: 253; upvalues: resolveItemForSelection (upval), u97 (val), u128 (val), u133 (val)
            return resolveItemForSelection(u97.sections, u128, u133)
        end,
        v1
    )
    local useMemo_5 = React.useMemo
    local v16 = {u97.sections, u128, u133}
    v13 = useMemo_5(
        function() -- Line: 257; upvalues: shopItemSelection (upval), u97 (val), u128 (val), u133 (val)
            return shopItemSelection.isRobuxBonusOnlySelection(u97.sections, u128, u133)
        end,
        v16
    )
    v1 = React.useCallback(
        function(a1) -- Line: 266; upvalues: u124 (val)
            u124(a1)
        end,
        {}
    )
    local u204, u205 = React.useState("")
    local v17, u210 = React.useState("")
    local v18 = {u204}

    React.useEffect(
        function() -- Line: 278; upvalues: u204 (val), Constants (upval), u210 (val)
            local v1
            local v2 = u204
            _, v1 = string.gsub(v2, " ", "")
            local v3 = #v2 - v1

            if not (Constants.SEARCH_MIN_LENGTH <= v3) then
                u210("")
                return
            end

            local u17 = false
            task.delay(
                Constants.SEARCH_DEBOUNCE_SECONDS,
                function() -- Line: 289; upvalues: u17 (ref), u210 (upval), u204 (upval)
                    if u17 then
                        return
                    end

                    u210(u204)
                end
            )

            return function() -- Line: 295; upvalues: u17 (ref)
                u17 = true
            end
        end,
        v18
    )

    local v19 = React.useCallback(
        function(a1) -- Line: 300; upvalues: u205 (val); types: a1: string
            u205(a1)
        end,
        {}
    )
    local v20 = React.useCallback(
        function(a1) -- Line: 306; upvalues: u205 (val), Constants (upval), u210 (val); types: a1: string
            local v1
            u205(a1)

            _, v1 = string.gsub(a1, " ", "")
            local v2 = #a1 - v1

            if Constants.SEARCH_MIN_LENGTH <= v2 then
                u210(a1)
                return
            end

            u210("")
        end,
        {}
    )
    local useCallback_5 = React.useCallback
    local v21 = {u97.sections}
    v18 = useCallback_5(
        function(a1, a2)
            -- Line: 318
            -- upvalues: resolveItemForSelection (upval), u97 (val), u129 (val), u134 (val)
            -- types: a1: string
            if a2 == nil or resolveItemForSelection(u97.sections, a1, a2) == nil then
                return
            end

            u129(a1)
            u134(a2)
        end,
        v21
    )
    local v22 = React.useCallback(
        function() -- Line: 329; upvalues: u129 (val), u134 (val)
            u129(nil)
            u134(nil)
        end,
        {}
    )
    v21, u242 = React.useState(false)
    local v23 = React.useCallback(
        function() -- Line: 336; upvalues: u242 (val)
            u242(true)
        end,
        {}
    )
    local v24 = React.useCallback(
        function() -- Line: 344; upvalues: u242 (val), u205 (val), u210 (val)
            u242(false)
            u205("")
            u210("")
        end,
        {}
    )
    local setItemsPerRow = u9.setItemsPerRow
    local v25, u259 = React.useState(false)
    local v26 = {setItemsPerRow, u259}
    local v27 = React.useCallback(
        function(a1)
            -- Line: 361
            -- upvalues: Constants (upval), setItemsPerRow (val), u259 (val)
            -- types: a1: userdata
            local X = a1.AbsoluteSize.X

            if X == 0 then
                return
            end

            local v1 = math.floor(X / Constants.MIN_TILE_WIDTH)
            setItemsPerRow((math.max(Constants.MIN_COLUMNS, (math.min(Constants.ITEMS_PER_SECTION, v1)))))
            u259(X < Constants.COMPACT_BREAKPOINT_WIDTH)
        end,
        v26
    )
    local FFlagEnableReportingFlowForExperienceShop = SharedFlags.FFlagEnableReportingFlowForExperienceShop
    v26 = false

    if FFlagEnableContentPersonalizationForExperienceShop then
        v26 = require(Parent.UniversalAppPolicy).getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceShop()
    end

    local v28 = useShopReportOverflow.useShopReportOverflow({
        isReportingEnabled = FFlagEnableReportingFlowForExperienceShop,
        isContentPersonalizationEnabled = if not FFlagEnableContentPersonalizationForExperienceShop then nil else v26,
        buildReportSession = React.useCallback(
            function() -- Line: 384; upvalues: AbuseVector (upval)
                return {
                    abuseVector = AbuseVector.InExperienceShop,
                    targetId = tostring(game.PlaceId),
                }
            end,
            {}
        ),
    })

    return {
        fullScreen = a1.fullScreen,
        overMediaColor = v2.Color.OverMedia.OverMedia_0.Color3,
        overMediaTransparency = v2.Color.OverMedia.OverMedia_0.Transparency,
        onClose = a1.toggleWindow,
        robuxPurchaseSuccess = v6,
        tabs = v10,
        hideTabs = FFlagHideHeaderForBuyRobuxInExperienceShop and v5 and v14,
        selectedCategoryId = v11,
        onCategorySelected = v1,
        searchQuery = u204,
        committedQuery = v17,
        onSearchQueryChanged = v19,
        onSearchSubmit = v20,
        isSearchOpen = v21,
        onSearchOpen = v23,
        onSearchCancel = v24,
        sections = u97.sections,
        selectedItem = v15,
        selectedItemDisableBuy = v13,
        onItemActivated = v18,
        onDetailsClose = v22,
        itemsPerRow = v4,
        onAbsoluteSizeChanged = v27,
        isReportingEnabled = v28.isReportingEnabled,
        isContentPersonalizationEnabled = v28.isContentPersonalizationEnabled,
        isOverflowMenuOpen = v28.isOverflowMenuOpen,
        topBarReportSession = v28.reportSession,
        onOverflowActivated = v28.onOverflowActivated,
        onOverflowMenuClosed = v28.onOverflowMenuClosed,
        onMenuItemActivated = v28.onMenuItemActivated,
        onTopBarReportClose = v28.onReportClose,
        offer = useShopOfferChip(InExperienceOffers.FeatureKeys.RobloxShop, v25),
    }
end