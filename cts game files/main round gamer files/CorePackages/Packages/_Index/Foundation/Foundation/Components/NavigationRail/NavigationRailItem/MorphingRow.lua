-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.MorphingRow
-- Decompile time: 19.73 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)
local MorphingRowIndicator = require(script.Parent.MorphingRowIndicator)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local getLabelTransparency = require(script.Parent.Parent.getLabelTransparency)
local joinBindables = require(Foundation.Utility.joinBindables)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function mapOffset(a1, a2, a3) -- Line: 51; types: a2: function, a3: function?
    return a1:map(function(a1) -- Line: 56; upvalues: a3 (val), a2 (val); types: a1: table
        return UDim2.fromOffset(a2(a1), if a3 == nil then 0 else a3(a1))
    end)
end

return function(a1)
    -- Line: 62
    -- upvalues: useTokens (val), StatusIndicatorSize (val), React (val), Flags (val), joinBindables (val)
    -- upvalues: getLabelTransparency (val), View (val), StateLayerAffordance (val), Text (val)
    -- upvalues: MorphingRowIndicator (val), blendTransparencies (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local Size_1000 = u2.Size.Size_1000
    local Size_600 = u2.Size.Size_600
    local Size_200 = u2.Size.Size_200
    local Size_1400 = u2.Size.Size_1400
    local u13 = if not a1.showCaption then Size_1000 else Size_1400
    local u21 = u2.Typography.CaptionSmall.FontSize
        * u2.Typography.CaptionSmall.LineHeight
    local u25 = (Size_1000 - Size_600) / 2
    local u29 = u25 + Size_600 + u2.Size.Size_100
    local indicator = a1.indicator and a1.indicator.value
    local u36 = indicator ~= nil
    local u41 = false

    if indicator ~= nil then
        u41 = indicator >= 10
    end

    local Thicker = u2.Stroke.Thicker
    local Size_50 = u2.Size.Size_50
    local Size_400 = if not u36 then u2.Size.Size_200 else u2.Size.Size_400
    local Size_500 = if not u36 then Size_400 else u2.Size.Size_500
    local Large = if not u36 then nil else StatusIndicatorSize.Large
    local u68, u69 = React.useBinding(0)
    local u76 = Size_500 + Thicker * 2
    local v2 = {u69, u76}
    local v3 = React.useCallback(
        function(a1) -- Line: 87; upvalues: u76 (val), u69 (val); types: a1: userdata
            local X = a1.AbsoluteSize.X
            local Y = a1.AbsoluteSize.Y

            if u76 > 0 and Y > 0 then
                X = X * u76 / Y
            end

            u69(X)
        end,
        v2
    )
    local useEffect = React.useEffect
    local v4 = {a1.indicator, u69}

    useEffect(
        function() -- Line: 98; upvalues: a1 (val), u69 (val)
            if a1.indicator == nil then
                u69(0)
            end
        end,
        v4
    )

    local useMemo = React.useMemo
    v4 = {
        a1.railWidth,
        a1.collapseProgress,
        a1.showCaption,
        u2,
        Size_1000,
        Size_600,
        Size_200,
        u13,
        u21,
        u29,
        u25,
    }
    local u158 = useMemo(
        function()
            -- Line: 105
            -- upvalues: u2 (val), Size_1000 (val), a1 (val), u29 (val), u21 (val), Size_200 (val), React (upval)
            -- upvalues: u13 (val), Flags (upval), u25 (val), Size_600 (val)
            local Size_300 = u2.Size.Size_300
            local Size_100 = u2.Size.Size_100
            local u9 = Size_300 + Size_100 + Size_1000 / 2
            local u10 = Size_1000
            local u18 = if not a1.showCaption then Size_1000 else u29 + u21 + Size_200
            local u22 = u9 - Size_1000 / 2

            return (React.joinBindings({railWidth = a1.railWidth, progress = a1.collapseProgress})):map(function(a1_2)
                -- Line: 117
                -- upvalues: Size_300 (val), u13 (upval), Flags (upval), a1 (upval), u9 (val), Size_100 (val), u22 (val)
                -- upvalues: u25 (upval), Size_600 (upval), Size_200 (upval), u10 (val), u18 (val)
                -- types: a1_2: table
                local v1
                local railWidth = a1_2.railWidth
                local progress = a1_2.progress
                local v2 = railWidth - 2 * Size_300
                local v3 = u13 + (1 - progress) * (v2 - u13)

                if Flags.FoundationNavigationRailPixelSnap then
                    v1 = math.floor(if not a1.showCaption then Size_100 * progress else (u9 - u13 / 2) * progress + Size_300 * (1 - progress))
                else
                    v1 = if not a1.showCaption then
                        Size_100 * progress
                    else
                        (u9 - u13 / 2) * progress + Size_300 * (1 - progress)
                end

                local v4 = if not Flags.FoundationNavigationRailPixelSnap then
                    if not a1.showCaption then Size_100 * (1 - progress) else u22 - v1
                else
                    (if not a1.showCaption then Size_100 else u22) - v1
                local v5 = v4 + u25 + Size_600
                local v6 = v3 - Size_200

                return {
                    progress = progress,
                    flowWidth = if not a1.showCaption then v2 else railWidth,
                    boxWidth = v3,
                    boxLeft = v1,
                    height = u10 + progress * (u18 - u10),
                    slotLeft = v4,
                    glyphRight = v5,
                    trailingRight = v6,
                }
            end)
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v5 = {
        u158,
        Size_1000,
        u29,
        Thicker,
        Size_200,
        u68,
        u36,
        u41,
        a1.showCaption,
        u2,
        u25,
        Size_50,
    }
    v2 = useMemo_2(
        function()
            -- Line: 166
            -- upvalues: u158 (val), Size_1000 (val), joinBindables (upval), u68 (val), Size_200 (val), Thicker (val)
            -- upvalues: getLabelTransparency (upval), u29 (val), u36 (val), a1 (val), u25 (val), u2 (val), u41 (val)
            -- upvalues: Size_50 (val)
            local v1 = {}

            local function u2_2(a1) -- Line: 168; types: a1: table
                return a1.flowWidth
            end

            local function u3(a1) -- Line: 170; types: a1: table
                return a1.height
            end

            v1.containerSize = u158:map(function(a1) -- Line: 56; upvalues: u3 (val), u2_2 (val); types: a1: table
                return UDim2.fromOffset(u2_2(a1), if u3 == nil then 0 else u3(a1))
            end)

            local function u10(a1) -- Line: 173; types: a1: table
                return a1.boxWidth
            end

            local function u11(a1) -- Line: 175; types: a1: table
                return a1.height
            end

            v1.boxSize = u158:map(function(a1) -- Line: 56; upvalues: u11 (val), u10 (val); types: a1: table
                return UDim2.fromOffset(u10(a1), if u11 == nil then 0 else u11(a1))
            end)

            local function u18(a1) -- Line: 178; types: a1: table
                return a1.boxLeft
            end

            local u19 = nil
            v1.boxPosition = u158:map(function(a1) -- Line: 56; upvalues: u19 (val), u18 (val); types: a1: table
                return UDim2.fromOffset(u18(a1), if u19 == nil then 0 else u19(a1))
            end)

            local function u26(a1) -- Line: 181; types: a1: table
                return a1.slotLeft
            end

            local u27 = nil
            v1.iconPosition = u158:map(function(a1) -- Line: 56; upvalues: u27 (val), u26 (val); types: a1: table
                return UDim2.fromOffset(u26(a1), if u27 == nil then 0 else u27(a1))
            end)

            local function u34(a1) -- Line: 184; upvalues: Size_1000 (upval); types: a1: table
                return a1.slotLeft + Size_1000
            end

            local u35 = nil
            v1.sidePosition = u158:map(function(a1) -- Line: 56; upvalues: u35 (val), u34 (val); types: a1: table
                return UDim2.fromOffset(u34(a1), if u35 == nil then 0 else u35(a1))
            end)
            v1.sideSize = joinBindables(
                {metrics = u158, badgeWidth = u68},
                function(a1)
                    -- Line: 189
                    -- upvalues: Size_200 (upval), Thicker (upval), Size_1000 (upval)
                    -- types: a1: table
                    local metrics = a1.metrics
                    return UDim2.fromOffset(math.max(0, metrics.boxWidth - (metrics.slotLeft + Size_1000) - (if not (0 < a1.badgeWidth) then 0 else a1.badgeWidth + Size_200 - Thicker)), Size_1000)
                end
            )
            v1.sideTransparency = u158:map(function(a1)
                -- Line: 201
                -- upvalues: getLabelTransparency (upval)
                -- types: a1: table
                return getLabelTransparency(a1.progress)
            end)
            v1.captionTransparency = u158:map(function(a1)
                -- Line: 204
                -- upvalues: getLabelTransparency (upval)
                -- types: a1: table
                return getLabelTransparency(1 - a1.progress)
            end)

            local function u58(a1) -- Line: 207; upvalues: Size_1000 (upval); types: a1: table
                return a1.slotLeft + Size_1000 / 2
            end

            local function u59(a1) -- Line: 209; upvalues: u29 (upval); types: a1: table
                return u29
            end

            v1.captionPosition = u158:map(function(a1) -- Line: 56; upvalues: u59 (val), u58 (val); types: a1: table
                return UDim2.fromOffset(u58(a1), if u59 == nil then 0 else u59(a1))
            end)
            v1.expandedIndicatorPosition = u158:map(function(a1)
                -- Line: 212
                -- upvalues: Thicker (upval), Size_1000 (upval)
                -- types: a1: table
                return UDim2.fromOffset(a1.boxLeft + a1.trailingRight + Thicker, Size_1000 / 2)
            end)
            v1.collapsedIndicatorPosition = u158:map(function(a1_2)
                -- Line: 215
                -- upvalues: u36 (upval), a1 (upval), u25 (upval), u2 (upval), Thicker (upval), u41 (upval)
                -- upvalues: Size_50 (upval)
                -- types: a1_2: table
                local v1 = a1_2.boxLeft + a1_2.glyphRight

                if not u36 then
                    return UDim2.fromOffset(v1 - Size_50, u25 + Size_50)
                end

                local v2 = (if not a1.showCaption then
                    0
                else
                    u25 - (u2.Size.Size_200 - Thicker))
                    - Thicker

                if u41 then
                    return UDim2.fromOffset(v1 + u2.Size.Size_250 + Thicker * 2, v2)
                end

                return UDim2.fromOffset(v1 + u2.Size.Size_50, v2)
            end)

            return v1
        end,
        v5
    )
    v4 = a1.isResizing == true
    local v6 = a1.indicator ~= nil and (v4 or (v2.sideTransparency:getValue()) < 1)
    local v7 = v5 and (v4 or (v2.captionTransparency:getValue()) < 1)
    local createElement = React.createElement
    local v8 = {Size = v2.containerSize, LayoutOrder = a1.LayoutOrder}
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {
        ZIndex = 2,
        Position = v2.boxPosition,
        Size = v2.boxSize,
        tag = {["radius-medium clip"] = true, ["bg-shift-200"] = a1.isActive},
        onActivated = a1.onActivated,
        onStateChanged = a1.onStateChanged,
        selection = {Selectable = a1.onActivated ~= nil},
        stateLayer = if a1.onActivated ~= nil then nil else {affordance = StateLayerAffordance.None},
        ref = a1.rowRef,
        testId = ("%*--row"):format(a1.testId),
    }
    local v11 = {
        Caption = if not a1.showCaption then
            nil
        else
            React.createElement(
                View,
                {
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = v2.captionPosition,
                    Size = UDim2.fromOffset(Size_1400, u21),
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            Text = a1.text,
                            textStyle = v2.captionTransparency:map(function(a1) -- Line: 285; types: a1: number
                                return {Transparency = a1}
                            end),
                            tag = {
                                ["size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end"] = true,
                                ["content-emphasis"] = a1.isActive,
                                ["content-default"] = not a1.isActive,
                            },
                            testId = ("%*--caption"):format(a1.testId),
                        }
                    ),
                }
            ),
        Icon = React.createElement(
            View,
            {
                tag = "row align-x-center align-y-center size-1000-1000",
                Position = v2.iconPosition,
            },
            a1.icon
        ),
        Label = if not a1.showSideLabel then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "row align-y-center padding-x-small",
                    Position = v2.sidePosition,
                    Size = v2.sideSize,
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            Text = a1.text,
                            textStyle = v2.sideTransparency:map(function(a1) -- Line: 311; types: a1: number
                                return {Transparency = a1}
                            end),
                            tag = {
                                ["size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end"] = true,
                                ["content-emphasis"] = a1.isActive,
                                ["content-default"] = not a1.isActive,
                            },
                            testId = ("%*--text"):format(a1.testId),
                        }
                    ),
                }
            ),
    }
    v9.Box = createElement_2(View, v10, v11)
    v9.ExpandedIndicator = if not v6 then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 3,
                tag = "auto-x",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = v2.expandedIndicatorPosition,
                onAbsoluteSizeChanged = v3,
                Size = UDim2.fromOffset(0, u76),
                padding = Thicker,
                testId = ("%*--indicator-expanded"):format(a1.testId),
            },
            {
                Badge = React.createElement(
                    MorphingRowIndicator,
                    {
                        indicator = a1.indicator,
                        size = Large,
                        transparency = v2.sideTransparency,
                        testId = ("%*--expanded-badge"):format(a1.testId),
                    }
                ),
            }
        )

    if not v7 then
        v1 = nil
    else
        local createElement_10 = React.createElement
        v10 = {ZIndex = 3, tag = "auto-x radius-circle"}
        v11 = if u36 then
            if not u41 then Vector2.new(0.5, 0) else Vector2.new(1, 0)
        else
            Vector2.new(0.5, 0.5)
        v10.AnchorPoint = v11
        v10.Position = v2.collapsedIndicatorPosition
        v10.Size = UDim2.fromOffset(0, Size_400 + Thicker * 2)
        v10.backgroundStyle = if a1.indicatorPlate == nil then
            nil
        else
            joinBindables(
                {style = a1.indicatorPlate, fade = v2.captionTransparency},
                function(a1) -- Line: 357; upvalues: blendTransparencies (upval)
                    return {
                        Color3 = a1.style.Color3,
                        Transparency = blendTransparencies(a1.style.Transparency, a1.fade),
                    }
                end
            )
        v10.testId = ("%*--indicator-collapsed"):format(a1.testId)
        v1 = createElement_10(
            View,
            v10,
            {
                Badge = React.createElement(
                    MorphingRowIndicator,
                    {
                        indicator = a1.indicator,
                        mask = a1.indicatorMask,
                        transparency = v2.captionTransparency,
                        testId = ("%*--collapsed-badge"):format(a1.testId),
                    }
                ),
            }
        )
    end

    v9.CollapsedIndicator = v1

    return createElement(View, v8, v9)
end