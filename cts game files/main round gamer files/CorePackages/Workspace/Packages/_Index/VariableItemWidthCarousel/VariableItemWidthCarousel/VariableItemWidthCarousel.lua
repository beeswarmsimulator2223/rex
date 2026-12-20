-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VariableItemWidthCarousel.VariableItemWidthCarousel.VariableItemWidthCarousel
-- Decompile time: 15.52 ms

local VariableItemWidthCarousel_2 = script:FindFirstAncestor("VariableItemWidthCarousel")
local Parent = VariableItemWidthCarousel_2.Parent
local CollectionViews = require(Parent.CollectionViews)
local React = require(Parent.React)
local CarouselScrollButtons = CollectionViews.CarouselScrollButtons
local CollectionHeader = CollectionViews.CollectionHeader
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Responsive = require(Parent.Responsive)
local useLastInput = Responsive.useLastInput
local usePreferredInput = Responsive.usePreferredInput
local useIsSpatial = Responsive.useIsSpatial
local useVariableItemWidthScrollHandlers = require(VariableItemWidthCarousel_2.useVariableItemWidthScrollHandlers)
local FFlagSduiOptionSelectorHeaderComponent = require(Parent.SharedFlags).FFlagSduiOptionSelectorHeaderComponent
local FFlagSduiComponentsUseFoundationTokens = require(Parent.SharedFlags).FFlagSduiComponentsUseFoundationTokens
local FFlagLuaAppSearchPillPersonalizedRecommendationsEntryPoint = (require(Parent.SharedFlags)).FFlagLuaAppSearchPillPersonalizedRecommendationsEntryPoint

local function areScrollButtonsEnabled(a1, a2, a3, a4)
    -- Line: 56
    -- upvalues: Responsive (val)
    -- types: a1: string, a2: string, a3: boolean, a4: boolean
    local v1

    if not a3 then
        return false
    end

    if a1 ~= Responsive.Input.Pointer then
        v1 = a4
    else
        v1 = true

        if a2 == Responsive.Input.Directional then
            v1 = a4
        end
    end

    return v1
end

function VariableItemWidthCarousel(a1, a2)
    -- Line: 73
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useDesignTokens (val)
    -- upvalues: useLastInput (val), usePreferredInput (val), useIsSpatial (val), Responsive (val), React (val)
    -- upvalues: useVariableItemWidthScrollHandlers (val), FFlagSduiOptionSelectorHeaderComponent (val)
    -- upvalues: CollectionHeader (val), FFlagLuaAppSearchPillPersonalizedRecommendationsEntryPoint (val)
    -- upvalues: CarouselScrollButtons (val)
    -- types: a1: table
    local createElement_4, headerComponent, hideHeaderButton, u90, v1, v2, v3
    local v4 = if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()
    local v5 = useLastInput()
    local v6 = usePreferredInput()
    local v7 = useIsSpatial()
    local items = a1.items
    local renderItem = a1.renderItem
    local itemPadding = a1.itemPadding
    local itemHeight = a1.itemHeight
    local v8 = a1.sideMargin or 0
    local calculateItemWidth = a1.calculateItemWidth
    local scrollingFrameRef = a1.scrollingFrameRef
    local title = a1.title and a1.title ~= ""
    local v9 = title

    if not v9 then
        v9 = true

        if a1.subtitle == nil then
            v9 = a1.tooltipInfoText ~= nil
        end
    end

    local scrollButtonsEnabled = a1.scrollButtonsEnabled

    if scrollButtonsEnabled then
        if v5 ~= Responsive.Input.Pointer then
            scrollButtonsEnabled = v7
        else
            scrollButtonsEnabled = true

            if v6 == Responsive.Input.Directional then
                scrollButtonsEnabled = v7
            end
        end
    end

    local v10 = {items, renderItem}
    local v11 = React.useMemo(
        function() -- Line: 91; upvalues: items (val), renderItem (val)
            local v1 = {}

            for i, v in ipairs(items) do
                v1[i] = (renderItem(v, i))
            end

            return v1
        end,
        v10
    )
    v1, v10, v2, v3, u90 = useVariableItemWidthScrollHandlers(items, itemPadding, calculateItemWidth, scrollingFrameRef, a1.scrollSpeed)
    local useCallback = React.useCallback
    local v12 = {u90, a1.onCanvasPositionChanged}
    local v13 = useCallback(
        function(a1_2) -- Line: 103; upvalues: u90 (val), a1 (val); types: a1_2: userdata?
            u90()

            if a1.onCanvasPositionChanged and a1_2 then
                a1.onCanvasPositionChanged(a1_2.CanvasPosition)
            end
        end,
        v12
    )
    local createElement = React.createElement
    local v14 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = a1.Position,
        LayoutOrder = a1.LayoutOrder,
        ref = a2,
    }
    local v15 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, v8), PaddingRight = UDim.new(0, v8)}
        ),
    }
    local createElement_3 = React.createElement
    local v16 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v16.Padding = UDim.new(0, if v9 then a1.headerContentPadding or v4.Size.Size_400 else if not FFlagSduiOptionSelectorHeaderComponent then 0 else if a1.headerComponent == nil then 0 else a1.headerContentPadding or v4.Size.Size_400)
    v15.UIListLayout = createElement_3("UIListLayout", v16)

    if not FFlagSduiOptionSelectorHeaderComponent then
        if not v9 then
            headerComponent = nil
        else
            createElement_4 = React.createElement
            v16 = {
                LayoutOrder = 1,
                title = a1.title,
                subtitle = a1.subtitle,
                tooltipInfoText = a1.tooltipInfoText,
                onActivateInfoIcon = a1.onActivateInfoIcon,
                tooltipSupportsVR = a1.tooltipSupportsVR,
                tooltipSupportsTenFootUi = a1.tooltipSupportsTenFootUi,
            }
            hideHeaderButton = true

            if not (#items < 1) then
                hideHeaderButton = a1.hideHeaderButton or not title
            end

            v16.hideButton = hideHeaderButton
            v16.onActivate = a1.onActivateHeader
            v16.buttonText = a1.headerButtonText
            v16.menuItems = if not FFlagLuaAppSearchPillPersonalizedRecommendationsEntryPoint then
                nil
            else
                a1.headerMenuItems
            headerComponent = createElement_4(CollectionHeader, v16)
        end
    elseif a1.headerComponent then
        headerComponent = a1.headerComponent
    elseif not v9 then
        headerComponent = nil
    else
        createElement_4 = React.createElement
        v16 = {
            LayoutOrder = 1,
            title = a1.title,
            subtitle = a1.subtitle,
            tooltipInfoText = a1.tooltipInfoText,
            onActivateInfoIcon = a1.onActivateInfoIcon,
            tooltipSupportsVR = a1.tooltipSupportsVR,
            tooltipSupportsTenFootUi = a1.tooltipSupportsTenFootUi,
        }
        hideHeaderButton = true

        if not (#items < 1) then
            hideHeaderButton = a1.hideHeaderButton or not title
        end

        v16.hideButton = hideHeaderButton
        v16.onActivate = a1.onActivateHeader
        v16.buttonText = a1.headerButtonText
        v16.menuItems = if not FFlagLuaAppSearchPillPersonalizedRecommendationsEntryPoint then
            nil
        else
            a1.headerMenuItems
        headerComponent = createElement_4(CollectionHeader, v16)
    end

    v15.Header = headerComponent
    v15.ContentFrame = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, itemHeight)},
        {
            DynamicScrollingFrame = React.createElement(
                "ScrollingFrame",
                {
                    AutomaticCanvasSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    CanvasSize = UDim2.new(0, 0, 0, itemHeight),
                    ClipsDescendants = false,
                    ElasticBehavior = Enum.ElasticBehavior.Always,
                    ScrollBarThickness = 0,
                    ScrollingDirection = Enum.ScrollingDirection.X,
                    Selectable = false,
                    Size = UDim2.new(1, 0, 0, itemHeight),
                    ZIndex = 1,
                    ref = scrollingFrameRef,
                    [React.Change.AbsoluteSize] = u90,
                    [React.Change.CanvasPosition] = v13,
                },
                {
                    React.createElement(
                        React.Fragment,
                        nil,
                        {
                            React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    Padding = UDim.new(0, itemPadding),
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                }
                            ),
                            React.createElement(React.Fragment, nil, v11),
                        }
                    ),
                }
            ),
            ScrollButtons = if not scrollButtonsEnabled then
                nil
            else
                React.createElement(
                    CarouselScrollButtons,
                    {
                        ZIndex = 2,
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, 0),
                        Size = UDim2.new(1, 2 * v8, 0, itemHeight),
                        buttonOffsetFromEdge = v4.Size.Size_200,
                        handleScrollLeft = v1,
                        handleScrollRight = v10,
                        leftScrollingEnabled = v2,
                        rightScrollingEnabled = v3,
                    }
                ),
        }
    )

    return createElement("Frame", v14, v15)
end

return React.forwardRef(VariableItemWidthCarousel)