-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiCollectionCarouselPlaceholder
-- Decompile time: 15.72 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local SignalsReact = require(Parent.SignalsReact)

require(Parent.SduiCompat)

local CollectionViews = require(Parent.CollectionViews)
local useCollectionLayout = CollectionViews.useCollectionLayout
local calculateItemWidth = CollectionViews.calculateItemWidth
local SduiPlaceholder = (require(Parent.SduiSharedContent)).SduiPlaceholder
local usePreferredTextSizeLineBudget = require(Parent.SduiSharedUtilities).usePreferredTextSizeLineBudget
local SharedFlags = require(Parent.SharedFlags)
local FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx = SharedFlags.FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx
local FFlagSduiCollectionCarouselPlaceholderItem = SharedFlags.FFlagSduiCollectionCarouselPlaceholderItem
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlags.FFlagSduiPreferredTextSizeLineBudgets
local u44 = game:DefineFastInt("LuaAppSduiCarouselPlaceholderHeaderMinWidthPct", 30)
local u50 = game:DefineFastInt("LuaAppSduiCarouselPlaceholderHeaderMaxWidthPct", 60)
local u54 = UDim.new(1, 72)

local function SduiCollectionCarouselItemPlaceholderRow(a1) -- Line: 53; upvalues: React (val); types: a1: table
    local createElement_2, v1, v2
    local useMemo = React.useMemo
    local v3 = {a1.itemSizeBinding}
    local v4 = useMemo(
        function() -- Line: 54; upvalues: a1 (val)
            return a1.itemSizeBinding:map(function(a1) -- Line: 55; types: a1: userdata
                return UDim2.new(0, a1.X, 0, a1.Y)
            end)
        end,
        v3
    )
    local v5 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, a1.gutter),
            }
        ),
    }

    for i = 1, if not (0 < a1.carouselPeek) then a1.itemsPerRow else a1.itemsPerRow + 1 do
        v2 = ("Item%*"):format(i)
        createElement_2 = React.createElement
        v1 = {
            ItemPlaceholder = React.cloneElement(
                a1.itemPlaceholderComponent,
                {transparencyBinding = a1.transparencyBinding}
            ),
        }
        v5[v2] = (createElement_2(
            "Frame",
            {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = i, Size = v4},
            v1
        ))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            LayoutOrder = a1.layoutOrder,
            Size = a1.rowSizeBinding,
        },
        v5
    )
end

return React.memo(function(a1)
    -- Line: 119
    -- upvalues: useTokens (val), FFlagSduiPreferredTextSizeLineBudgets (val), usePreferredTextSizeLineBudget (val)
    -- upvalues: useCollectionLayout (val), SignalsReact (val), u54 (val)
    -- upvalues: FFlagSduiCollectionCarouselPlaceholderItem (val), React (val), calculateItemWidth (val), u44 (val)
    -- upvalues: u50 (val), SduiPlaceholder (val), FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx (val)
    -- upvalues: SduiCollectionCarouselItemPlaceholderRow (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local Scale = v3.Config.UI.Scale
    local u11 = nil

    if FFlagSduiPreferredTextSizeLineBudgets then
        u11 = usePreferredTextSizeLineBudget(a1.preferredTextSizeLineCount)
    end

    local u15 = useCollectionLayout(a1.collectionItemSize)
    local u19 = SignalsReact.useSignalBinding(u15.getContainerWidth)
    local itemHeightFromWidth = a1.itemHeightFromWidth

    if not itemHeightFromWidth then
        itemHeightFromWidth = u54
    end

    local u22 = nil

    if not FFlagSduiCollectionCarouselPlaceholderItem then
        local useMemo_3 = React.useMemo
        v1 = {}
        local itemsPerRow_2 = u15.itemsPerRow
        local gutter_2 = u15.gutter
        local margin_2 = u15.margin
        local carouselPeek_2 = u15.carouselPeek
        v1[1] = u19
        v1[2] = itemsPerRow_2
        v1[3] = gutter_2
        v1[4] = margin_2
        v1[5] = carouselPeek_2
        v1[6] = itemHeightFromWidth
        v1[7] = Scale
        v1[8] = if not FFlagSduiPreferredTextSizeLineBudgets then nil else u11
        v2 = useMemo_3(
            function()
                -- Line: 173
                -- upvalues: u19 (val), calculateItemWidth (upval), u15 (val), itemHeightFromWidth (val), Scale (val)
                -- upvalues: u11 (ref)
                return u19:map(function(a1)
                    -- Line: 174
                    -- upvalues: calculateItemWidth (upval), u15 (upval), itemHeightFromWidth (upval), Scale (upval)
                    -- upvalues: u11 (upval)
                    -- types: a1: number
                    return UDim2.new(1, 0, 0, (math.max((calculateItemWidth(u15.itemsPerRow, u15.gutter, u15.margin, a1, 0, u15.carouselPeek)) * itemHeightFromWidth.Scale + itemHeightFromWidth.Offset * Scale + (u11 or 0), 0)))
                end)
            end,
            v1
        )
    else
        local useMemo = React.useMemo
        v1 = {}
        local itemsPerRow = u15.itemsPerRow
        local gutter = u15.gutter
        local margin = u15.margin
        local carouselPeek = u15.carouselPeek
        v1[1] = u19
        v1[2] = itemsPerRow
        v1[3] = gutter
        v1[4] = margin
        v1[5] = carouselPeek
        v1[6] = itemHeightFromWidth
        v1[7] = Scale
        v1[8] = if not FFlagSduiPreferredTextSizeLineBudgets then nil else u11
        u22 = useMemo(
            function()
                -- Line: 137
                -- upvalues: u19 (val), calculateItemWidth (upval), u15 (val), itemHeightFromWidth (val), Scale (val)
                -- upvalues: u11 (ref)
                return u19:map(function(a1)
                    -- Line: 138
                    -- upvalues: calculateItemWidth (upval), u15 (upval), itemHeightFromWidth (upval), Scale (upval)
                    -- upvalues: u11 (upval)
                    -- types: a1: number
                    local v1 = calculateItemWidth(u15.itemsPerRow, u15.gutter, u15.margin, a1, 0, u15.carouselPeek)
                    return Vector2.new(v1, (math.max(v1 * itemHeightFromWidth.Scale + itemHeightFromWidth.Offset * Scale + (u11 or 0), 0)))
                end)
            end,
            v1
        )
        v1 = {u22}
        v2 = React.useMemo(
            function() -- Line: 166; upvalues: u22 (ref)
                return u22:map(function(a1) -- Line: 167; types: a1: userdata
                    return UDim2.new(1, 0, 0, a1.Y)
                end)
            end,
            v1
        )
    end

    local Medium = if not FFlagSduiCollectionCarouselPlaceholderItem then
        v3.Padding.Medium
    else
        if not a1.hideHeader then v3.Padding.Medium else 0
    local v4 = React.useMemo(
        function() -- Line: 208; upvalues: u44 (upval), u50 (upval)
            local v1 = u44 / 100
            local v2 = u50 / 100

            return v1 + math.random() * (v2 - v1)
        end,
        {}
    )
    local createElement = React.createElement
    local v5 = {
        AnchorPoint = a1.anchorPoint,
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.layoutOrder,
        Position = a1.position,
        Size = UDim2.fromScale(1, 0),
        ZIndex = a1.zIndex,
    }
    local Tag = React.Tag
    v5[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    local v6 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, Medium),
            }
        ),
    }
    v6.Header = if not FFlagSduiCollectionCarouselPlaceholderItem or not a1.hideHeader then
        React.createElement(
            SduiPlaceholder,
            {
                layoutOrder = 1,
                backgroundStyle = a1.backgroundStyle,
                cornerRadius = a1.cornerRadius,
                size = UDim2.new(v4, 0, 0, FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx * Scale),
                transparencyBinding = a1.transparencyBinding,
            }
        )
    else
        nil
    local v7 = if not FFlagSduiCollectionCarouselPlaceholderItem or not a1.itemPlaceholderComponent then
        React.createElement(
            SduiPlaceholder,
            {
                layoutOrder = 2,
                backgroundStyle = a1.backgroundStyle,
                cornerRadius = a1.cornerRadius,
                size = v2,
                transparencyBinding = a1.transparencyBinding,
            }
        )
    else
        React.createElement(
            SduiCollectionCarouselItemPlaceholderRow,
            {
                layoutOrder = 2,
                carouselPeek = u15.carouselPeek,
                gutter = u15.gutter,
                itemPlaceholderComponent = a1.itemPlaceholderComponent,
                itemSizeBinding = u22,
                itemsPerRow = u15.itemsPerRow,
                rowSizeBinding = v2,
                transparencyBinding = a1.transparencyBinding,
            }
        )
    v6.Row = v7

    return (createElement("Frame", v5, v6))
end)