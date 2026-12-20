-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridView
-- Decompile time: 14.16 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local AddNewCard = require(AvatarWorkshop.Components.AddNewCard.AddNewCard)
local Corner = require(AvatarWorkshop.Enums.Corner)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local FFlagAXAvatarWorkshopOutfitBackgrounds = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopOutfitBackgrounds)
local ItemCard = require(AvatarWorkshop.Components.ItemCard.ItemCard)
local FFlagAvatarWorkshopCompatibilityWarnings = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local PresetAvatarsBanner = require(AvatarWorkshop.Components.AvatarCompatibility.PresetAvatarsBanner)
local ItemSlotsLayoutContext = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext)

require(AvatarWorkshop.Constants.TileShape)

local VirtualizedGrid = require(AvatarWorkshop.Components.VirtualizedGrid.VirtualizedGrid)
local InventoryGridConstants = require(script.Parent.InventoryGridConstants)

require(script.Parent.InventoryGridTypes)

local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local useLocalization = Localization.Hooks.useLocalization
local u78 = {}
u78[1] = {
    testId = "--avatar-workshop-itemcard-pinned-badge",
    corner = Corner.TopRight,
    name = IconName.Pin,
    variant = IconVariant.Filled,
}
local u83 = {}
u83[1] = {
    testId = "avatar-workshop-compatibility-flag",
    corner = Corner.TopLeft,
    name = IconName.CircleI,
}
local u87 = {}
u87[1] = u83[1]
u87[2] = u78[1]

local function getCornerIcons(a1)
    -- Line: 55
    -- upvalues: FFlagAXAvatarWorkshopPinning (val), FFlagAvatarWorkshopCompatibilityWarnings (val), u87 (val)
    -- upvalues: u83 (val), u78 (val)
    local isPinned = FFlagAXAvatarWorkshopPinning and a1.isPinned

    if FFlagAvatarWorkshopCompatibilityWarnings and a1.showCompatibilityFlag then
        if isPinned then
            return u87
        end

        return u83
    end

    if isPinned then
        return u78
    end

    return nil
end

local function renderItem(a1, a2, a3)
    -- Line: 66
    -- upvalues: InventoryGridConstants (val), React (val), AddNewCard (val)
    -- upvalues: FFlagAvatarWorkshopCompatibilityWarnings (val), ItemCard (val)
    -- upvalues: FFlagAXAvatarWorkshopOutfitBackgrounds (val), FFlagAXAvatarWorkshopPinning (val), u87 (val), u83 (val)
    -- upvalues: u78 (val)
    -- types: a3: boolean?
    if a1.id == InventoryGridConstants.ADD_NEW_ITEM_ID then
        return React.createElement(
            AddNewCard,
            {
                onActivated = if not FFlagAvatarWorkshopCompatibilityWarnings then
                    a1.onActivated
                else
                    if not a3 then a1.onActivated else nil,
                tileShape = a2,
            }
        )
    end

    local createElement_2 = React.createElement
    local v1 = {showDetails = false, image = a1.image}
    v1.backgroundImage = if not FFlagAXAvatarWorkshopOutfitBackgrounds then nil else a1.backgroundImage
    v1.title = a1.title
    v1.tileShape = a2
    v1.isSelected = a1.isSelected
    local isPinned = FFlagAXAvatarWorkshopPinning and a1.isPinned
    v1.cornerIcons = if not FFlagAvatarWorkshopCompatibilityWarnings then
        if not isPinned then nil else u78
    else
        if not a1.showCompatibilityFlag then
            if not isPinned then nil else u78
        else
            if not isPinned then u83 else u87
    v1.onActivated = if not FFlagAvatarWorkshopCompatibilityWarnings then
        a1.onActivated
    else
        if not a3 then a1.onActivated else nil

    return createElement_2(ItemCard, v1)
end

local function keyExtractor(a1) -- Line: 85
    return a1.id
end

local function renderFooter(a1, a2)
    -- Line: 91
    -- upvalues: React (val), Foundation (val), InputSize (val)
    -- types: a2: table
    if a1.isLoadingNextPage then
        return React.createElement(
            Foundation.View,
            {tag = "align-x-center size-full-0 auto-y padding-medium"},
            {Loading = React.createElement(Foundation.Loading)}
        )
    end

    if a1.hasNextPageError then
        return React.createElement(
            Foundation.View,
            {tag = "col align-x-center gap-small size-full-0 auto-y padding-medium"},
            {
                Message = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-body-small content-muted",
                        LayoutOrder = 1,
                        Text = a2.loadMoreItemsError,
                    }
                ),
                Retry = React.createElement(
                    Foundation.Button,
                    {
                        testId = "--avatar-workshop-inventorygrid-button-retry-next-page",
                        LayoutOrder = 2,
                        size = InputSize.Small,
                        text = a2.tryAgain,
                        onActivated = a1.onRetry,
                    }
                ),
            }
        )
    end

    return nil
end

local function insetFromTop(a1, a2) -- Line: 123; upvalues: React (val), Foundation (val); types: a2: number
    return React.createElement(
        Foundation.View,
        {tag = "size-full", padding = {top = UDim.new(0, a2)}},
        {State = a1}
    )
end

local function InventoryGridContent(a1, a2)
    -- Line: 132
    -- upvalues: FFlagAvatarWorkshopCompatibilityWarnings (val), useLocalization (val), React (val)
    -- upvalues: ItemSlotsLayoutContext (val), renderItem (val), insetFromTop (val), Foundation (val)
    -- upvalues: VirtualizedGrid (val), keyExtractor (val), renderFooter (val)
    -- types: a2: string
    local v1 = if not FFlagAvatarWorkshopCompatibilityWarnings then "InventoryGridView" else a2
    local v2 = useLocalization({
        loadItemsError = "Feature.AvatarWorkshop.Message.LoadItemsError",
        loadMoreItemsError = "Feature.AvatarWorkshop.Message.LoadMoreItemsError",
        noItemsOwned = "Feature.AvatarWorkshop.Message.NoItemsOwned",
        tryAgain = "Feature.AvatarWorkshop.Action.TryAgain",
    })
    local v3 = React.useContext(ItemSlotsLayoutContext)
    local contentInsetTop = v3.contentInsetTop
    local tileShape = a1.tileShape
    local u18 = if not FFlagAvatarWorkshopCompatibilityWarnings then nil else a1.showPresetBanner == true
    local v4 = if not FFlagAvatarWorkshopCompatibilityWarnings then {tileShape} else {tileShape, u18}
    local v5 = React.useCallback(
        function(a1) -- Line: 146; upvalues: renderItem (upval), tileShape (val), u18 (val)
            return renderItem(a1, tileShape, u18)
        end,
        v4
    )

    if a1.hasFetchError then
        return insetFromTop(
            React.createElement(
                Foundation.View,
                {tag = "size-full padding-large", testId = v1},
                {
                    ErrorState = React.createElement(
                        Foundation.Empty,
                        {
                            text = v2.loadItemsError,
                            button = {text = v2.tryAgain, onActivated = a1.onRetry},
                        }
                    ),
                }
            ),
            contentInsetTop
        )
    end

    if a1.isLoadingInitialPage then
        return insetFromTop(
            React.createElement(
                Foundation.View,
                {tag = "align-x-center align-y-center size-full", testId = v1},
                {Loading = React.createElement(Foundation.Loading)}
            ),
            contentInsetTop
        )
    end

    if a1.isEmpty then
        return insetFromTop(
            React.createElement(
                Foundation.View,
                {tag = "size-full padding-large", testId = v1},
                {
                    EmptyState = React.createElement(
                        Foundation.Empty,
                        {text = v2.noItemsOwned}
                    ),
                }
            ),
            contentInsetTop
        )
    end

    return React.createElement(
        Foundation.View,
        {tag = "size-full padding-x-large", testId = v1},
        {
            Grid = React.createElement(
                VirtualizedGrid,
                {
                    data = a1.items,
                    fallbackNumColumns = a1.fallbackNumColumns,
                    minItemWidth = a1.minItemWidth,
                    minColumns = a1.minColumns,
                    lastMeasuredGridWidth = a1.lastMeasuredGridWidth,
                    onGridWidthChanged = a1.onGridWidthChanged,
                    rowGap = a1.rowGap,
                    columnGap = a1.columnGap,
                    contentPaddingTop = a1.contentPaddingY + contentInsetTop,
                    contentPaddingBottom = a1.contentPaddingY,
                    renderItem = v5,
                    keyExtractor = keyExtractor,
                    onEndReached = a1.onEndReached,
                    onScroll = v3.onContentScrolled,
                    ListFooterSlot = renderFooter(a1, v2),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 218
    -- upvalues: FFlagAvatarWorkshopCompatibilityWarnings (val), InventoryGridContent (val), React (val)
    -- upvalues: Foundation (val), PresetAvatarsBanner (val)
    if FFlagAvatarWorkshopCompatibilityWarnings and a1.showPresetBanner == true then
        return React.createElement(
            Foundation.View,
            {tag = "col gap-medium size-full padding-top-medium", testId = "InventoryGridView"},
            {
                Banner = React.createElement(
                    Foundation.View,
                    {tag = "size-full-0 auto-y padding-x-large", LayoutOrder = 1},
                    {Banner = React.createElement(PresetAvatarsBanner)}
                ),
                GridContent = React.createElement(
                    Foundation.View,
                    {
                        tag = "fill size-full-0",
                        GroupTransparency = 0.6,
                        LayoutOrder = 2,
                        testId = "avatar-workshop-inventory-grid-content",
                    },
                    {Grid = InventoryGridContent(a1, "avatar-workshop-inventory-grid-state")}
                ),
            }
        )
    end

    return InventoryGridContent(a1, "InventoryGridView")
end