-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.useResponsivePanelLayoutProps
-- Decompile time: 22.48 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local MarketplaceService = game:GetService("MarketplaceService")
local Parent = AvatarExperienceInspectAndBuy.Parent
local tutils = require(Parent.tutils)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local VerifiedBadges = require(Parent.VerifiedBadges)
local Localization = require(Parent.Localization)
local FFlagAXInspectAndBuyAvatarBackground = require(Parent.AvatarExperienceFlags).FFlagAXInspectAndBuyAvatarBackground
local useLocalization = Localization.Hooks.useLocalization
local useItemSelectionStore = (require(AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext)).useItemSelectionStore

require(AvatarExperienceInspectAndBuy.Components.Common.ResponsivePanelLayout)

local AvatarItemsViewLayout = require(AvatarExperienceInspectAndBuy.Components.ItemsView.AvatarItemsViewLayout)
local ItemDetailsLayout = require(AvatarExperienceInspectAndBuy.Components.ItemDetails.ItemDetailsLayout)
local ViewportLayout = require(AvatarExperienceInspectAndBuy.Components.ItemsView.ViewportLayout)
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)

require(AvatarExperienceInspectAndBuy.Types)

local useRemoteBulkPurchaseEvent = require(AvatarExperienceInspectAndBuy.Hooks.useRemoteBulkPurchaseEvent)
require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)

local getItemThumbnailUrl = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local usePurchaseButtonProps = require(AvatarExperienceInspectAndBuy.Components.usePurchaseButtonProps)
local useInspectPlayer = require(AvatarExperienceInspectAndBuy.Hooks.useInspectPlayer)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local formatNumber = require(AvatarExperienceInspectAndBuy.Utils.formatNumber)

local function selectView(a1) -- Line: 52
    return a1.view
end

local function selectInspectPreviewDetails(a1) -- Line: 56
    return a1.avatarPreviewDetails
end

local function shouldRenderSecondPanel(a1, a2) -- Line: 67; upvalues: ViewType (val)
    if a1 == ViewType.WideLandscape then
        return true
    end

    if a1 ~= ViewType.Wide and a1 ~= ViewType.Compact then
        return false
    end

    return not a2
end

local u104 = {}
u104[ViewType.WideLandscape] = {
    tag = "size-full row align-y-center align-x-center",
    showRightBorder = true,
    layoutOrder = {first = 1, second = 2},
    panelSizes = {first = UDim2.new(0.65, 0, 1, 0), second = UDim2.new(0.35, 0, 1, 0)},
}
u104[ViewType.Wide] = {
    tag = "size-full col align-y-center align-x-center",
    showRightBorder = false,
    layoutOrder = {first = 2, second = 1},
    panelSizes = {first = UDim2.new(1, 0, 0.65, 0), second = UDim2.new(1, 0, 0.35, 0)},
}
u104[ViewType.Compact] = {
    tag = "size-full col align-y-center align-x-center",
    showRightBorder = false,
    layoutOrder = {first = 2, second = 1},
    panelSizes = {first = UDim2.new(1, 0, 0.7, 0), second = UDim2.new(1, 0, 0.3, 0)},
}

return function(a1)
    -- Line: 130
    -- upvalues: useSelector (val), selectView (val), tutils (val), ViewType (val), React (val)
    -- upvalues: selectInspectPreviewDetails (val), useRemoteBulkPurchaseEvent (val), useInspectPlayer (val)
    -- upvalues: formatNumber (val), useTokens (val), useItemSelectionStore (val), useLocalization (val)
    -- upvalues: VerifiedBadges (val), usePurchaseButtonProps (val), useEventConnection (val), MarketplaceService (val)
    -- upvalues: ItemDetailsLayout (val), AvatarItemsViewLayout (val), FFlagAXInspectAndBuyAvatarBackground (val)
    -- upvalues: ViewportLayout (val), getItemThumbnailUrl (val), u104 (val)
    -- types: a1: table
    local u5 = useSelector(selectView, tutils.deepEqual)
    local u9 = u5 == ViewType.WideLandscape
    local u13, u14 = React.useState(nil)
    local u19, u20 = React.useState({isTryOnEnabled = false, tryOnItem = {}})
    local items = useSelector(selectInspectPreviewDetails, tutils.deepEqual).items
    local v1, v2, v3 = useRemoteBulkPurchaseEvent(items, a1.analytics)
    local u35 = useInspectPlayer()
    local u38 = formatNumber(v3)
    local u40 = useTokens()
    local u42 = useItemSelectionStore()
    local u46 = React.useRef(nil)
    local u50 = React.useRef(0)
    local u74 = useLocalization({
        bulkPurchaseButtonText = "Feature.Catalog.Label.BuyItems",
        total = "Feature.Catalog.Label.TotalUnformatted",
        headerText = if not u35.hasVerifiedBadge then
            {"InGame.InspectMenu.Label.Avatar", PLAYER_NAME = u35.playerName}
        else
            {
                "InGame.InspectMenu.Label.VerifiedAvatar",
                PLAYER_NAME = u35.playerName,
                VERIFIED_BADGE = VerifiedBadges.emoji.verified,
            },
        totalItems = if not items then
            nil
        else
            {"Feature.Catalog.Feature.Catalog.Label.TotalItemsParenthesis", itemCount = #items},
    })
    local useCallback = React.useCallback
    local v4 = {a1.analytics}
    local u84 = useCallback(
        function(a1_2) -- Line: 174; upvalues: u20 (val), a1 (val)
            u20(function(a1_3) -- Line: 175; upvalues: a1_2 (val), a1 (upval)
                local v1 = a1_2
                local v2 = not a1_3.isTryOnEnabled

                if v2 then
                    a1.analytics.reportTryOnButtonClicked(a1_2.itemType, a1_2.itemId)
                end

                if not v2 then
                    v1 = {}
                end

                return {isTryOnEnabled = v2, tryOnItem = v1}
            end)
        end,
        v4
    )
    local u98 = usePurchaseButtonProps({
        purchaseButtonText = u74.bulkPurchaseButtonText,
        onBulkPurchase = v1,
        isDisabled = not v2,
        selectedItem = u13,
        localizedStrings = u74,
        formattedTotalPrice = u38,
        onPromptPurchase = a1.onPromptPurchase,
    })

    useEventConnection(MarketplaceService.PromptBulkPurchaseFinished, a1.onBulkPurchaseFinished)

    local v5 = {u13}
    React.useEffect(
        function() -- Line: 214; upvalues: u46 (val), u50 (val)
            if u46.current then
                u46.current.CanvasPosition = Vector2.new(0, u50.current)
            end
        end,
        v5
    )

    local useEffect_2 = React.useEffect
    v5 = {u13, a1.onItemDetailsOpened}

    useEffect_2(
        function() -- Line: 221; upvalues: u13 (val), a1 (val)
            if u13 then
                a1.onItemDetailsOpened(u13)
            end
        end,
        v5
    )

    local useCallback_2 = React.useCallback
    v5 = {u42, a1.onInspectMenuClosed}
    local u129 = useCallback_2(
        function() -- Line: 227; upvalues: u42 (val), a1 (val)
            u42.clearAll()
            a1.onInspectMenuClosed()
        end,
        v5
    )

    local function v6()
        -- Line: 233
        -- upvalues: u13 (val), React (upval), ItemDetailsLayout (upval), u5 (val), u14 (val), u20 (val), a1 (val)
        -- upvalues: ViewType (upval), u98 (val), u84 (val), u19 (val), formatNumber (upval)
        -- upvalues: AvatarItemsViewLayout (upval), items (val), u74 (val), u129 (val), u46 (val), u50 (val), u38 (val)
        if u13 then
            return (React.createElement(
                ItemDetailsLayout,
                {
                    itemDetailsViewProps = {
                        view = u5,
                        item = u13,
                        onItemDetailsClosed = function() -- Line: 239; upvalues: u14 (upval), u20 (upval)
                            u14(nil)
                            u20({isTryOnEnabled = false, tryOnItem = {}})
                        end,
                        onToggleFavorite = a1.onToggleFavorite,
                        openAttributionOverlay = a1.openAttributionOverlay,
                        purchaseButtonProps = if u5 ~= ViewType.Wide then nil else u98.purchaseButtonProps,
                        onToggleTryOn = u84,
                        renderTryOnViewport = a1.renderTryOnViewport,
                        tryOnState = u19,
                        localPlayerModel = a1.localPlayerModel,
                        formatNumber = formatNumber,
                    },
                    buyActionBarProps = u98,
                    view = u5,
                }
            ))
        end

        return (React.createElement(
            AvatarItemsViewLayout,
            {
                view = u5,
                items = items,
                headerText = u74.headerText,
                onInspectMenuClosed = u129,
                onItemCardActivated = function(a1) -- Line: 265; upvalues: u46 (upval), u50 (upval), u14 (upval)
                    if u46.current then
                        u50.current = u46.current.CanvasPosition.Y
                    end

                    u14(a1)
                end,
                subheaderText = {leftSlotLabel = u74.totalItems or "", rightSlotPrice = u38},
                buyActionBarProps = u98,
                ref = u46,
            }
        ))
    end

    local avatarBackgroundImageUrl = if not FFlagAXInspectAndBuyAvatarBackground then
        nil
    else
        if u13 then nil else a1.avatarBackgroundImageUrl

    local function v7()
        -- Line: 286
        -- upvalues: React (upval), ViewportLayout (upval), u5 (val), u13 (val), getItemThumbnailUrl (upval), u35 (val)
        -- upvalues: u14 (val), a1 (val), u9 (val), u98 (val), u19 (val), avatarBackgroundImageUrl (val), u40 (val)
        local createElement = React.createElement
        local v1 = ViewportLayout
        local v2 = {
            view = u5,
            thumbnailUrl = if not u13 then
                "rbxthumb://type=Avatar&id=" .. (tostring(u35.playerId)) .. "&w=420&h=420"
            else
                getItemThumbnailUrl(u13) or "",
            backButtonProps = {
                onBackButtonClick = if not u13 then
                    a1.onInspectMenuClosed
                else
                    function() -- Line: 294; upvalues: u14 (upval)
                        u14(nil)
                    end,
            },
        }
        local v3 = {AspectRatio = 1, ScaleType = Enum.ScaleType.Crop}
        local v4 = if not u9 then UDim2.new(1, 0, 1, 0) else UDim2.new(1, 0, 0, 0)
        v3.Size = v4
        v2.viewportProps = v3
        v2.buyActionBarProps = u98
        v2.Size = UDim2.new(1, 0, 1, 0)
        v2.renderTryOnViewport = a1.renderTryOnViewport
        v2.tryOnState = u19
        v2.backgroundImageUrl = avatarBackgroundImageUrl
        v2.thumbnailPadding = if u13 then
            {
                left = UDim.new(0, u40.Padding.XXLarge),
                right = UDim.new(0, u40.Padding.XXLarge),
                top = UDim.new(0, u40.Padding.XXLarge),
                bottom = UDim.new(0, u40.Padding.XXLarge),
            }
        else
            if not avatarBackgroundImageUrl then
                nil
            else
                {top = UDim.new(0, u40.Padding.Medium)}

        return createElement(v1, v2)
    end

    local v8 = {view = u5, renderFirstPanel = v6}
    v8.renderSecondPanel = if not (if u5 ~= ViewType.WideLandscape then
        if u5 == ViewType.Wide then
            not u13
        else
            if u5 ~= ViewType.Compact then false else not u13
    else
        true) then
        nil
    else
        v7
    local v9 = u104[u5] or u104[ViewType.Wide]
    v8.panelConfig = v9

    return v8
end