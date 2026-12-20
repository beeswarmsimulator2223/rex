-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Grid.CollectionGrid
-- Decompile time: 7.94 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useTokens = require(Parent.Foundation).Hooks.useTokens
local t = require(Parent.t)
local validateProps = require(Parent.DiscoveryUtils).validateProps
local useCollectionSizeBindings = require(CollectionViews.useCollectionSizeBindings)
local CollectionHeader = require(CollectionViews.CollectionHeader)
local GridOfCollectionItems = require(CollectionViews.Grid.GridOfCollectionItems)

require(CollectionViews.CollectionViewTypes)

local useCollectionLayout = require(CollectionViews.CollectionLayoutStore.useCollectionLayout)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppRfyRevealRows = SharedFlags.FFlagLuaAppRfyRevealRows
local FFlagLuaAppSortHeaderAnchorTag = SharedFlags.FFlagLuaAppSortHeaderAnchorTag
local FFlagSduiCollectionGridRevealRows = SharedFlags.FFlagSduiCollectionGridRevealRows
local FFlagSduiComponentsUseFoundationTokens = SharedFlags.FFlagSduiComponentsUseFoundationTokens
local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = SharedFlags.FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
local strictInterface = t.strictInterface
local v1 = {
    testId = t.optional(t.string),
    Position = t.optional(t.UDim2),
    LayoutOrder = t.optional(t.number),
}
v1.ZIndex = if FFlagLuaAppRfyRevealRows then
    t.optional(t.number)
else
    if not FFlagSduiCollectionGridRevealRows then nil else t.optional(t.number)
v1.containerRef = t.optional(t.union(t.table, t.callback))
v1.verticalPadding = t.optional(t.number)
v1.maxNumRows = t.optional(t.number)
v1.verticalScrollingFrameRef = t.optional(t.table)
v1.collectionItemSize = t.optional(t.string)
v1.numColumns = t.optional(t.number)
v1.items = t.table
v1.renderItem = t.callback
v1.getItemHeight = t.callback
v1.columnGap = t.optional(t.number)
v1.sideMargin = t.optional(t.number)
v1.title = t.optional(t.union(t.string, t.callback))
v1.subtitle = t.optional(t.string)
v1.tooltipInfoText = t.optional(t.string)
v1.onActivateInfoIcon = t.optional(t.callback)
v1.tooltipSupportsVR = t.optional(t.boolean)
v1.tooltipSupportsTenFootUi = t.optional(t.boolean)
v1.onActivateHeader = t.optional(t.callback)
v1.headerButtonText = t.optional(t.string)
v1.headerTag = if not FFlagLuaAppSortHeaderAnchorTag then nil else t.optional(t.string)
v1.onViewableItemsChanged = t.optional(t.callback)
v1.onContainerSizeChanged = t.optional(t.callback)
v1.hideHeaderButton = t.optional(t.boolean)
v1.bufferRowsBelowScreen = t.optional(t.number)
v1.bufferRowsAboveScreen = t.optional(t.number)
v1.disableRelativeGap = t.optional(t.boolean)
v1.headerComponent = t.optional(t.table)
v1.headerMenuItems = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
    nil
else
    t.optional(t.table)
v1.thresholdRowsFromBottom = t.optional(t.number)
v1.onReachedThresholdFromEnd = t.optional(t.union(t.table, t.callback))
local u186 = strictInterface(v1)
local u187 = {numColumns = 0, columnGap = 0, sideMargin = 0, verticalPadding = 0}

return (React.memo(function(a1)
    -- Line: 183
    -- upvalues: validateProps (val), u186 (val), Cryo (val), u187 (val), useCollectionLayout (val), ArgCheck (val)
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useDesignTokens (val)
    -- upvalues: useCollectionSizeBindings (val), React (val), FFlagLuaAppRfyRevealRows (val)
    -- upvalues: FFlagSduiCollectionGridRevealRows (val), CollectionHeader (val), FFlagLuaAppSortHeaderAnchorTag (val)
    -- upvalues: FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint (val), GridOfCollectionItems (val)
    -- types: a1: table
    local headerComponent, v1, v2, v3
    validateProps(u186, a1)

    local v4 = Cryo.Dictionary.join(u187, a1)
    local sideMargin = v4.sideMargin
    local v5 = useCollectionLayout(v4.collectionItemSize)
    local numColumns = a1.numColumns or v5.itemsPerRow
    local columnGap = a1.columnGap or v5.gutter
    local verticalPadding = a1.verticalPadding or v5.verticalGap

    ArgCheck.assert(numColumns >= 1)
    ArgCheck.assert(sideMargin >= 0)
    ArgCheck.assert(verticalPadding >= 0)
    ArgCheck.assert(columnGap >= 0)

    local v6 = if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()
    local Size_400 = v6.Size.Size_400
    v3, _, v1, v2 = useCollectionSizeBindings(numColumns, columnGap, sideMargin, 0, v4.getItemHeight, v4.onContainerSizeChanged)
    local title = v4.title and v4.title ~= ""
    local createElement = React.createElement
    local v7 = {
        ref = v4.containerRef,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = v4.Position,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = v4.LayoutOrder,
    }
    v7.ZIndex = if FFlagLuaAppRfyRevealRows then
        v4.ZIndex
    else
        if not FFlagSduiCollectionGridRevealRows then nil else v4.ZIndex
    local Tag = React.Tag
    v7[Tag] = if not v4.testId then nil else ("data-testid=%*"):format(v4.testId)
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [React.Change.AbsoluteSize] = v1,
        ["ref"] = v2,
    }
    local v10 = {
        UIPadding = if not (sideMargin > 0) then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, sideMargin),
                    PaddingRight = UDim.new(0, sideMargin),
                }
            ),
    }
    local createElement_4 = React.createElement
    local v11 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v11.Padding = UDim.new(0, if title then Size_400 else if not v4.headerComponent then nil else Size_400)
    v10.UIListLayout = createElement_4("UIListLayout", v11)

    if not v4.headerComponent then
        local createElement_5 = React.createElement
        v11 = {
            LayoutOrder = 1,
            title = v4.title,
            subtitle = v4.subtitle,
            tooltipInfoText = v4.tooltipInfoText,
            onActivateInfoIcon = v4.onActivateInfoIcon,
            tooltipSupportsVR = v4.tooltipSupportsVR,
            tooltipSupportsTenFootUi = v4.tooltipSupportsTenFootUi,
        }
        local hideHeaderButton = true

        if not (#v4.items < 1) then
            hideHeaderButton = v4.hideHeaderButton or not title
        end

        v11.hideButton = hideHeaderButton
        v11.onActivate = v4.onActivateHeader
        v11.buttonText = v4.headerButtonText
        v11.headerTag = if not FFlagLuaAppSortHeaderAnchorTag then nil else v4.headerTag
        v11.menuItems = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
            nil
        else
            v4.headerMenuItems
        headerComponent = createElement_5(CollectionHeader, v11)
    else
        headerComponent = v4.headerComponent
    end

    v10.Header = headerComponent
    v10.GridOfItems = React.createElement(
        GridOfCollectionItems,
        {
            LayoutOrder = 2,
            verticalScrollingFrameRef = v4.verticalScrollingFrameRef,
            onViewableItemsChanged = v4.onViewableItemsChanged,
            itemSizeBinding = v3,
            maxNumRows = v4.maxNumRows,
            numColumns = numColumns,
            items = v4.items,
            renderItem = v4.renderItem,
            columnGap = columnGap,
            sideMargin = sideMargin,
            verticalPadding = verticalPadding,
            bufferRowsBelowScreen = v4.bufferRowsBelowScreen,
            bufferRowsAboveScreen = v4.bufferRowsAboveScreen,
            disableRelativeGap = v4.disableRelativeGap,
            thresholdRowsFromBottom = v4.thresholdRowsFromBottom,
            onReachedThresholdFromEnd = v4.onReachedThresholdFromEnd,
        }
    )
    v8.CollectionContent = createElement_2("Frame", v9, v10)

    return createElement("Frame", v7, v8)
end))