-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiCollectionGridPlaceholder
-- Decompile time: 12.72 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CollectionViews = require(Parent.CollectionViews)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiSharedContent = require(Parent.SduiSharedContent)
local SignalsReact = require(Parent.SignalsReact)
local usePreferredTextSizeLineBudget = require(Parent.SduiSharedUtilities).usePreferredTextSizeLineBudget
local FFlagSduiPreferredTextSizeLineBudgets = require(Parent.SharedFlags).FFlagSduiPreferredTextSizeLineBudgets
local u35 = UDim.new(0.5625, 48)

return React.memo(function(a1)
    -- Line: 30
    -- upvalues: Foundation (val), CollectionViews (val), SignalsReact (val), React (val)
    -- upvalues: FFlagSduiPreferredTextSizeLineBudgets (val), usePreferredTextSizeLineBudget (val), u35 (val)
    -- upvalues: SduiCoreSystem (val), SduiSharedContent (val)
    -- types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local Scale = v2.Config.UI.Scale
    local v3 = CollectionViews.useCollectionLayout(a1.collectionItemSize)
    local itemsPerRow = v3.itemsPerRow
    local gutter = v3.gutter
    local verticalGap = v3.verticalGap
    local u18 = SignalsReact.useSignalBinding(v3.getContainerWidth)
    local u22, u23 = React.useBinding(0)
    local u28 = if not FFlagSduiPreferredTextSizeLineBudgets then
        0
    else
        usePreferredTextSizeLineBudget(a1.preferredTextSizeLineCount)
    local itemHeightFromWidth = a1.itemHeightFromWidth

    if not itemHeightFromWidth then
        itemHeightFromWidth = u35
    end

    local u39 = math.max(0, (math.floor(a1.rowCount or 3)))
    local Size_400 = if not a1.headerComponent then 0 else v2.Size.Size_400
    local v4 = {Size_400}
    local v5 = React.useMemo(
        function() -- Line: 43; upvalues: Size_400 (val)
            return {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, Size_400),
            }
        end,
        v4
    )
    local v6 = {u23}
    local v7 = React.useCallback(
        function(a1) -- Line: 51; upvalues: u23 (val); types: a1: userdata
            u23(a1.AbsoluteSize.X)
        end,
        v6
    )
    local v8 = {u22, u18, itemsPerRow, gutter, itemHeightFromWidth, Scale, u28, u39, verticalGap}
    v4, v6 = React.useMemo(
        function()
            -- Line: 56
            -- upvalues: React (upval), u22 (val), u18 (val), CollectionViews (upval), itemsPerRow (val), gutter (val)
            -- upvalues: itemHeightFromWidth (val), Scale (val), u28 (val), u39 (val), verticalGap (val)
            local v1 = (React.joinBindings({measured = u22, container = u18})):map(function(a1)
                -- Line: 59
                -- upvalues: CollectionViews (upval), itemsPerRow (upval), gutter (upval), itemHeightFromWidth (upval)
                -- upvalues: Scale (upval), u28 (upval)
                -- types: a1: table
                return (math.max(0, (CollectionViews.calculateItemWidth(itemsPerRow, gutter, 0, if not (0 < a1.measured) then a1.container else a1.measured, 0)) * itemHeightFromWidth.Scale + itemHeightFromWidth.Offset * Scale + u28))
            end)
            local u22_2 = UDim.new(1 / itemsPerRow, (math.floor(-gutter * (itemsPerRow - 1) / itemsPerRow)))

            return (v1:map(function(a1) -- Line: 68; upvalues: u22_2 (val); types: a1: number
                return UDim2.new(u22_2, UDim.new(0, a1))
            end)),
                v1:map(function(a1) -- Line: 71; upvalues: u39 (upval), verticalGap (upval); types: a1: number
                    return UDim2.new(1, 0, 0, u39 * math.floor(a1) + (math.max(0, u39 - 1)) * verticalGap)
                end)
        end,
        v8
    )

    if u39 == 0 then
        return nil
    end

    local headerComponent = a1.headerComponent
    local itemPlaceholderComponent = a1.itemPlaceholderComponent
    local transparencyBinding = a1.transparencyBinding

    if transparencyBinding then
        v1 = {transparencyBinding = transparencyBinding}

        if headerComponent then
            headerComponent = SduiCoreSystem.cloneWithLocalProps(headerComponent, v1)
        end

        if itemPlaceholderComponent then
            itemPlaceholderComponent = SduiCoreSystem.cloneWithLocalProps(itemPlaceholderComponent, v1)
        end
    end

    v1 = itemPlaceholderComponent
        or React.createElement(
            SduiSharedContent.SduiPlaceholderTile,
            {imageAspectRatio = 1.7777777777777777, transparencyBinding = transparencyBinding}
        )
    local v9 = {
        Layout = React.createElement(
            "UIGridLayout",
            {
                CellSize = v4,
                CellPadding = UDim2.fromOffset(gutter, verticalGap),
                FillDirectionMaxCells = itemsPerRow,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v10 = u39 * itemsPerRow

    for i = 1, v10 do
        v9[("Placeholder%*"):format(i)] = v1
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "size-full-0 auto-y",
            backgroundStyle = v2.Color.None,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            ZIndex = a1.zIndex,
            testId = a1.testId,
            layout = v5,
        },
        {
            HeaderContainer = if not headerComponent then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "col align-x-center size-full-0 auto-y",
                        LayoutOrder = 1,
                        backgroundStyle = v2.Color.None,
                    },
                    {Header = headerComponent}
                ),
            Grid = React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 2,
                    backgroundStyle = v2.Color.None,
                    Size = v6,
                    onAbsoluteSizeChanged = v7,
                },
                v9
            ),
        }
    )
end)