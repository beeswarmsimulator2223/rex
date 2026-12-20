-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Components.PlayerContextualMenuComponent
-- Decompile time: 11.21 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local UIBlox = require(Parent.UIBlox)
local BaseMenu = UIBlox.App.Menu.BaseMenu
local useCursor = UIBlox.App.SelectionCursor.useCursor
local PlayerContextualMenuHeader = require(script.Parent.PlayerContextualMenuHeader)
local FFlagPlayerContextualMenuFitToViewport = require(Parent_2.Flags.FFlagPlayerContextualMenuFitToViewport)

local function noop() -- Line: 19
end

local u38 = {}
u38.width = UDim.new(1, 0)

local function getCardLayout(a1, a2) -- Line: 58; types: a1: table, a2: table
    local v1, v2
    local v3 = a1.container
        / (if not (0 < a1.scaleReference) then 1 else a1.scaleReference / 100)
    local v4 = a1.content / v1
    local v5 = a2.minScrollHeight + a2.cornerRadius * 2
    local v6 = (if not (v3 > 0) then (1 / 0) else math.max(v3 - a2.viewportMargin * 2, v5))
        < v4

    return {
        isContentMeasured = v4 > 0,
        isOverflowing = v6,
        height = if not v6 then v4 else v2,
        inset = if not v6 then 0 else a2.cornerRadius,
    }
end

local function useFitToViewport(a1, a2, a3)
    -- Line: 78
    -- upvalues: React (val), Dash (val), getCardLayout (val)
    -- types: a1: number, a2: number, a3: number
    local v1 = {a1, a2, a3}
    local u10 = React.useMemo(
        function() -- Line: 79; upvalues: a1 (val), a2 (val), a3 (val)
            return {viewportMargin = a1, cornerRadius = a2, minScrollHeight = a3}
        end,
        v1
    )
    local u14, u15 = React.useBinding({container = 0, content = 0, scaleReference = 0})
    local v2, u20 = React.useState(false)
    local v3 = {u14, u10}
    local u27 = React.useCallback(
        function(a1)
            -- Line: 96
            -- upvalues: Dash (upval), u14 (val), u15 (val), u20 (val), getCardLayout (upval), u10 (val)
            -- types: a1: table
            local v1 = Dash.join(u14:getValue(), a1)
            u15(v1)
            u20(getCardLayout(v1, u10).isOverflowing)
        end,
        v3
    )
    local v4 = {u27}
    local v5 = React.useCallback(
        function(a1) -- Line: 102; upvalues: u27 (val); types: a1: userdata
            u27({container = a1.AbsoluteSize.Y})
        end,
        v4
    )
    local v6 = {u27}
    v3 = React.useCallback(
        function(a1) -- Line: 106; upvalues: u27 (val); types: a1: userdata
            u27({content = a1.AbsoluteSize.Y})
        end,
        v6
    )
    local v7 = {u27}
    v4 = React.useCallback(
        function(a1) -- Line: 110; upvalues: u27 (val); types: a1: userdata
            u27({scaleReference = a1.AbsoluteSize.Y})
        end,
        v7
    )
    local v8 = {u14, u10}
    local u52 = React.useMemo(
        function() -- Line: 114; upvalues: u14 (val), getCardLayout (upval), u10 (val)
            return u14:map(function(a1) -- Line: 115; upvalues: getCardLayout (upval), u10 (upval); types: a1: table
                return (getCardLayout(a1, u10))
            end)
        end,
        v8
    )
    local v9 = {u52}
    v7 = React.useMemo(
        function() -- Line: 121; upvalues: u52 (val)
            return u52:map(function(a1) -- Line: 122; types: a1: table
                if a1.isContentMeasured then
                    return Enum.AutomaticSize.None
                end

                return Enum.AutomaticSize.Y
            end)
        end,
        v9
    )
    local v10 = {u52}
    local v11 = {u52}

    return {
        isOverflowing = v2,
        automaticSize = v7,
        scrollViewSize = React.useMemo(
            function() -- Line: 127; upvalues: u52 (val)
                return u52:map(function(a1) -- Line: 128; types: a1: table
                    return UDim2.new(1, 0, 0, if not a1.isContentMeasured then 0 else a1.height - a1.inset * 2)
                end)
            end,
            v10
        ),
        inset = React.useMemo(
            function() -- Line: 133; upvalues: u52 (val)
                return u52:map(function(a1) -- Line: 134; types: a1: table
                    return UDim.new(0, a1.inset)
                end)
            end,
            v11
        ),
        onContainerAbsoluteSizeChanged = v5,
        onContentAbsoluteSizeChanged = v3,
        onScaleReferenceAbsoluteSizeChanged = v4,
    }
end

return function(a1)
    -- Line: 159
    -- upvalues: Dash (val), u38 (val), useCursor (val), useDesignTokens (val), React (val)
    -- upvalues: FFlagPlayerContextualMenuFitToViewport (val), useFitToViewport (val), PlayerContextualMenuHeader (val)
    -- upvalues: BaseMenu (val), ScrollView (val), View (val), noop (val)
    -- types: a1: table
    local v1
    local u5 = Dash.join(u38, a1)
    local v2 = useCursor()
    local v3 = useDesignTokens(function(a1) -- Line: 162
        return {
            overlayBackgroundColor3 = a1.Color.Common.Scrim.Color3,
            overlayBackgroundTransparency = a1.Color.Common.Scrim.Transparency,
            backgroundColor = a1.Color.Surface.Surface_0.Color3,
            backgroundTransparency = a1.Color.Surface.Surface_0.Transparency,
            menuCornerRadius = a1.Radius.Medium,
            viewportMargin = a1.Size.Size_400,
            minScrollHeight = a1.Size.Size_1400,
        }
    end)
    local v4, u15 = React.useState(0)
    local v5 = nil

    if FFlagPlayerContextualMenuFitToViewport then
        v5 = useFitToViewport(v3.viewportMargin, v3.menuCornerRadius, v3.minScrollHeight)
    end

    local useCallback = React.useCallback
    local v6 = {u5.headerProps}
    local v7 = useCallback(
        function()
            -- Line: 183
            -- upvalues: React (upval), PlayerContextualMenuHeader (upval), Dash (upval), u5 (val), u15 (val)
            return React.createElement(
                PlayerContextualMenuHeader,
                Dash.join(
                    u5.headerProps,
                    {onHeaderHeightChanged = u15}
                )
            )
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = v3.overlayBackgroundColor3,
        BackgroundTransparency = v3.overlayBackgroundTransparency,
        ZIndex = -1,
    }
    local AbsoluteSize = React.Change.AbsoluteSize
    v8[AbsoluteSize] = if not v5 then nil else v5.onContainerAbsoluteSizeChanged
    local v9 = {}

    if not v5 then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local v10 = {BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 100)}
        v10[React.Change.AbsoluteSize] = v5.onScaleReferenceAbsoluteSizeChanged
        v1 = createElement_2("Frame", v10)
    end

    v9.ScaleReference = v1
    v9.PositionFrame = React.createElement(
        "TextButton",
        {
            AutoButtonColor = false,
            Text = "",
            ZIndex = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = v3.backgroundColor,
            BackgroundTransparency = v3.backgroundTransparency,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Selectable = #u5.buttonProps == 0,
            SelectionImageObject = v2,
            Size = UDim2.new(u5.width, UDim.new(0, 0)),
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v3.menuCornerRadius)}
            ),
            CardPadding = if not v5 then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {PaddingTop = v5.inset, PaddingBottom = v5.inset}
                ),
            BaseMenu = if not v5 then
                React.createElement(
                    BaseMenu,
                    {
                        topElementRounded = false,
                        enableTokenOverride = true,
                        buttonProps = u5.buttonProps,
                        width = u5.width,
                        renderHeader = v7,
                        headerHeight = v4,
                    }
                )
            else
                nil,
            CardScrollView = if not v5 then
                nil
            else
                React.createElement(
                    ScrollView,
                    {
                        AutomaticSize = v5.automaticSize,
                        Size = v5.scrollViewSize,
                        scroll = {
                            AutomaticSize = v5.automaticSize,
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            CanvasSize = UDim2.new(),
                            ScrollingDirection = Enum.ScrollingDirection.Y,
                        },
                        selection = {Selectable = false},
                    },
                    {
                        Content = React.createElement(
                            View,
                            {
                                tag = "col size-full-0 auto-y",
                                onAbsoluteSizeChanged = v5.onContentAbsoluteSizeChanged,
                            },
                            {
                                HeaderFrame = React.createElement(
                                    View,
                                    {LayoutOrder = 1, tag = "size-full-0 auto-y"},
                                    {
                                        Header = React.createElement(
                                            PlayerContextualMenuHeader,
                                            Dash.join(
                                                u5.headerProps,
                                                {onHeaderHeightChanged = noop}
                                            )
                                        ),
                                    }
                                ),
                                BaseMenu = React.createElement(
                                    BaseMenu,
                                    {
                                        topElementRounded = false,
                                        enableTokenOverride = true,
                                        layoutOrder = 2,
                                        bottomElementRounded = not v5.isOverflowing,
                                        buttonProps = u5.buttonProps,
                                        width = u5.width,
                                    }
                                ),
                            }
                        ),
                    }
                ),
        }
    )

    return createElement("Frame", v8, v9)
end