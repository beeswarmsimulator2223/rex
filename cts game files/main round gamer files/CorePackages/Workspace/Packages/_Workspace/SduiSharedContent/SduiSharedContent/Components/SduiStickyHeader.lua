-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiStickyHeader
-- Decompile time: 7.92 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Divider = Foundation.Divider
local Orientation = Foundation.Enums.Orientation

require(Parent.SduiCompat)
require(Parent.SduiCoreSystem)

local useScrollAwayHeaderPosition = (require(Parent.SduiSharedUtilities)).useScrollAwayHeaderPosition
local buildSduiFeedChildren = require(SduiSharedContent.Components.buildSduiFeedChildren)

local function buildWrappedItems(a1) -- Line: 37; upvalues: buildSduiFeedChildren (val); types: a1: table
    return buildSduiFeedChildren({
        componentType = "StickyHeader",
        negateImpressionIndex = true,
        configs = a1.stickyItems,
        sduiContext = a1.sduiContext,
        debugName = a1.debugName or "StickyHeader",
        extraLocalProps = a1.extraLocalProps,
        impressionsTag = a1.impressionsTag,
        selectionBehaviorLeft = a1.selectionBehaviorLeft,
        selectionBehaviorRight = a1.selectionBehaviorRight,
    })
end

return React.memo(function(a1)
    -- Line: 51
    -- upvalues: buildWrappedItems (val), React (val), useScrollAwayHeaderPosition (val), View (val), Divider (val)
    -- upvalues: Orientation (val)
    -- types: a1: table
    local v1 = buildWrappedItems(a1)
    local u12, u13 = React.useBinding(UDim2.new(1, 0, 0, 0))
    local scrollAway = a1.sduiContext.scrollAway
    local scrollAwayHeight = if not scrollAway then nil else scrollAway.scrollAwayHeight
    local v2 = useScrollAwayHeaderPosition({
        enabled = scrollAway ~= nil,
        scrollAwayHeight = scrollAwayHeight,
        headerHeightBinding = if not scrollAway then nil else scrollAway.headerHeightBinding,
    })
    local v3 = React.useCallback(
        function(a1) -- Line: 62; upvalues: u13 (val); types: a1: userdata
            u13(UDim2.new(1, 0, 0, a1.AbsoluteSize.Y))
        end,
        {}
    )
    local u48 = if not scrollAwayHeight then 0 else math.max(0, scrollAwayHeight)
    local v4 = {u12, u48}
    local v5 = React.useMemo(
        function() -- Line: 68; upvalues: u12 (val), u48 (val)
            return u12:map(function(a1) -- Line: 69; upvalues: u48 (upval); types: a1: userdata
                return UDim2.new(1, 0, 0, a1.Y.Offset + u48)
            end)
        end,
        v4
    )

    if next(v1) == nil then
        return nil
    end

    local backgroundStyle = a1.backgroundStyle
    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Size = u12,
        LayoutOrder = a1.layoutOrder or 1,
        ZIndex = a1.zIndex or 1,
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {}
    local createElement_3 = React.createElement
    local v9 = {
        BorderSizePixel = 0,
        ZIndex = 0,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = v5,
    }
    v9.BackgroundColor3 = if not backgroundStyle then nil else backgroundStyle.Color3
    v9.BackgroundTransparency = if not backgroundStyle then
        0
    else
        if backgroundStyle.Transparency == nil then 0 else backgroundStyle.Transparency
    v8.Background = createElement_3("Frame", v9)
    local createElement_4 = React.createElement
    v9 = {
        tag = a1.contentTag,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        onAbsoluteSizeChanged = v3,
    }
    v9.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local v10 = {
        TopSpacer = if not a1.paddingTop or not (0 < a1.paddingTop) then
            nil
        else
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, a1.paddingTop),
                }
            ),
        StickyContent = React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = 2,
                layout = {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, a1.gapBetweenItems),
                },
            },
            v1
        ),
    }
    v10.BottomSpacer = if not a1.paddingBottom or not (0 < a1.paddingBottom) then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0, a1.paddingBottom),
            }
        )
    v10.StickyDivider = React.createElement(
        Divider,
        {LayoutOrder = 4, orientation = Orientation.Horizontal}
    )
    v8.Content = createElement_4(View, v9, v10)
    v7.Translation = createElement_2(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = false,
            Size = u12,
            Position = v2,
        },
        v8
    )

    return createElement("Frame", v6, v7)
end)