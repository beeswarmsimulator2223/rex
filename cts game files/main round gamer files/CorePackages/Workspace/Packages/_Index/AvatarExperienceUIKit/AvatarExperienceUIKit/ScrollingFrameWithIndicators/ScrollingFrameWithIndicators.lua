-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ScrollingFrameWithIndicators.ScrollingFrameWithIndicators
-- Decompile time: 16.52 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local makeOtterSpringValue = require(AvatarExperienceUIKit.Utils.makeOtterSpringValue)
local shouldShowScrollArrowsForInputType = require(AvatarExperienceUIKit.Utils.shouldShowScrollArrowsForInputType)
local getFixedTabHeight = require(AvatarExperienceUIKit.Utils.getFixedTabHeight)
local gradientTransparency = require(script.Parent.gradientTransparency)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local FFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlags.FFlagAXCategoryTabFullRowTapArea
local FFlagAXFixScrollingFrameGradientOverlap = AvatarExperienceFlags.FFlagAXFixScrollingFrameGradientOverlap
local FFlagAXTabGroupScrollOnlyWhenClipped = AvatarExperienceFlags.FFlagAXTabGroupScrollOnlyWhenClipped
local u53 = {dampingRatio = 1, frequency = 5}
local u54 = {name = IconName.ChevronLargeLeft, variant = IconVariant.Filled}
local u57 = {name = IconName.ChevronLargeRight, variant = IconVariant.Filled}

local function scrollingFrameCanScrollLeft(a1) -- Line: 41; types: a1: userdata
    return 0 < a1.CanvasPosition.X
end

local function scrollingFrameCanScrollRight(a1) -- Line: 45; types: a1: userdata
    return a1.AbsoluteSize.X < a1.AbsoluteCanvasSize.X - a1.CanvasPosition.X
end

local function getCanvasPosition(a1) -- Line: 49; types: a1: number
    return Vector2.new(a1, 0)
end

local function gradientTransparency_2(a1, a2, a3) -- Line: 53; types: a1: table, a2: number, a3: number
    local v1 = 1 - a3
    local v2 = v1 * a1[1]
    local v3 = v1 * a1[2]
    local v4 = a1[3]

    if v4 < 1 then
        return nil
    end

    local v5 = if not (v4 < a2) then a2 / v4 else 1
    local v6 = {}

    if not (v2 > 0) then
        table.insert(v6, (NumberSequenceKeypoint.new(0, 1)))
    else
        table.insert(v6, (NumberSequenceKeypoint.new(0, 1 - v2)))
        table.insert(v6, (NumberSequenceKeypoint.new(v5, 1 - v2)))
        table.insert(v6, (NumberSequenceKeypoint.new(v5 + v5 * v2, 1)))
    end

    if not (v3 > 0) then
        table.insert(v6, (NumberSequenceKeypoint.new(1, 1)))
    else
        table.insert(v6, (NumberSequenceKeypoint.new(1 - v5 * v3 - v5, 1)))
        table.insert(v6, (NumberSequenceKeypoint.new(1 - v5, 1 - v3)))
        table.insert(v6, (NumberSequenceKeypoint.new(1, 1 - v3)))
    end

    return NumberSequence.new(v6)
end

local function makeGradientTransparency(a1, a2)
    -- Line: 90
    -- upvalues: FFlagAXFixScrollingFrameGradientOverlap (val), gradientTransparency (val), gradientTransparency_2 (val)
    -- types: a1: number, a2: number
    return function(a1_2)
        -- Line: 91
        -- upvalues: FFlagAXFixScrollingFrameGradientOverlap (upval), gradientTransparency (upval), a1 (val), a2 (val)
        -- upvalues: gradientTransparency_2 (upval)
        -- types: a1_2: table
        if FFlagAXFixScrollingFrameGradientOverlap then
            return gradientTransparency.fittedGradientTransparency(a1_2, a1, a2)
        end

        return gradientTransparency_2(a1_2, a1, a2)
    end
end

local function makeButtonTransparency(a1) -- Line: 99; types: a1: table
    return 1 - a1[1] * a1[2]
end

local function isVisibleFromTransparency(a1) -- Line: 105; types: a1: number
    return a1 < 1
end

return React.forwardRef(function(a1, a2)
    -- Line: 134
    -- upvalues: useTokens (val), FFlagAXCategoryMenuVisualFixes (val), FFlagAXCategoryTabFullRowTapArea (val)
    -- upvalues: useAnimatedBinding (val), React (val), Responsive (val), shouldShowScrollArrowsForInputType (val)
    -- upvalues: FFlagAXTabGroupScrollOnlyWhenClipped (val), getCanvasPosition (val)
    -- upvalues: FFlagAXFixScrollingFrameGradientOverlap (val), gradientTransparency (val), gradientTransparency_2 (val)
    -- upvalues: makeButtonTransparency (val), isVisibleFromTransparency (val), ReactOtter (val)
    -- upvalues: makeOtterSpringValue (val), u53 (val), getFixedTabHeight (val), View (val), IconButton (val)
    -- upvalues: InputSize (val), u54 (val), u57 (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local BackgroundTransparency = a1.BackgroundTransparency

    if not BackgroundTransparency then
        BackgroundTransparency = v2.Color.Common.NavigationBar.Transparency
    end

    local BackgroundColor3 = a1.BackgroundColor3 or v2.Color.Common.NavigationBar.Color3
    local Size_150 = if not FFlagAXCategoryMenuVisualFixes then
        v2.Size.Size_100
    else
        v2.Size.Size_150

    if FFlagAXCategoryTabFullRowTapArea then
        Size_150 = 0
    end

    local v3 = if not FFlagAXCategoryMenuVisualFixes then Size_150 else Size_150 * 2
    local u34 = v2.Size.Size_300 * 2
    local u37, u38 = useAnimatedBinding(0)
    local u41, u42 = useAnimatedBinding(0)
    local u46, u47 = React.useBinding(0)
    local u50, u51 = useAnimatedBinding(0)
    local v4, u56 = React.useState(false)
    local u65 = nil

    if FFlagAXCategoryMenuVisualFixes then
        u65 = shouldShowScrollArrowsForInputType((Responsive.useLastInput()))
    end

    local u73 = nil
    local v5 = nil

    if FFlagAXTabGroupScrollOnlyWhenClipped then
        local u72 = React.useRef(nil)
        u73 = u72
        v5 = React.useCallback(
            function() -- Line: 172; upvalues: u72 (val)
                u72.current = nil
            end,
            {}
        )
    end

    local u84, u85 = useAnimatedBinding(0, v5)
    local u89 = React.useRef(nil)
    local v6 = React.useMemo(
        function() -- Line: 180; upvalues: u84 (val), getCanvasPosition (upval)
            return u84:map(getCanvasPosition)
        end,
        {}
    )
    local v7 = if not FFlagAXTabGroupScrollOnlyWhenClipped then
        {v2, BackgroundTransparency}
    else
        {u34, BackgroundTransparency}
    local v8 = React.useMemo(
        function()
            -- Line: 185
            -- upvalues: React (upval), u37 (val), u41 (val), u46 (val), u34 (val), BackgroundTransparency (val)
            -- upvalues: FFlagAXFixScrollingFrameGradientOverlap (upval), gradientTransparency (upval)
            -- upvalues: gradientTransparency_2 (upval)
            local v1 = React.joinBindings({u37, u41, u46})
            local u7 = u34
            local u8 = BackgroundTransparency

            return v1:map(function(a1)
                -- Line: 91
                -- upvalues: FFlagAXFixScrollingFrameGradientOverlap (upval), gradientTransparency (upval), u7 (val)
                -- upvalues: u8 (val), gradientTransparency_2 (upval)
                -- types: a1: table
                if FFlagAXFixScrollingFrameGradientOverlap then
                    return gradientTransparency.fittedGradientTransparency(a1, u7, u8)
                end

                return gradientTransparency_2(a1, u7, u8)
            end)
        end,
        v7
    )
    local u134 = React.useMemo(
        function() -- Line: 197; upvalues: React (upval), u41 (val), u50 (val), makeButtonTransparency (upval)
            return (React.joinBindings({u41, u50})):map(makeButtonTransparency)
        end,
        {}
    )
    local u140 = React.useMemo(
        function() -- Line: 201; upvalues: React (upval), u37 (val), u50 (val), makeButtonTransparency (upval)
            return (React.joinBindings({u37, u50})):map(makeButtonTransparency)
        end,
        {}
    )
    local v9 = React.useMemo(
        function() -- Line: 208; upvalues: u140 (val), isVisibleFromTransparency (upval)
            return u140:map(isVisibleFromTransparency)
        end,
        {}
    )
    local v10 = React.useMemo(
        function() -- Line: 212; upvalues: u134 (val), isVisibleFromTransparency (upval)
            return u134:map(isVisibleFromTransparency)
        end,
        {}
    )
    local v11 = React.useCallback(
        function()
            -- Line: 216
            -- upvalues: u89 (val), u85 (val), ReactOtter (upval), makeOtterSpringValue (upval), u53 (upval)
            -- upvalues: FFlagAXTabGroupScrollOnlyWhenClipped (upval), u73 (ref)
            local current = u89.current

            if current then
                u85(ReactOtter.instant(current.CanvasPosition.X))
                u85(makeOtterSpringValue(current.AbsoluteCanvasSize.X - current.AbsoluteSize.X, u53))

                if FFlagAXTabGroupScrollOnlyWhenClipped and u73 then
                    u73.current = current.AbsoluteCanvasSize.X - current.AbsoluteSize.X
                end
            end
        end,
        {}
    )
    local v12 = React.useCallback(
        function()
            -- Line: 232
            -- upvalues: u89 (val), u85 (val), ReactOtter (upval), makeOtterSpringValue (upval), u53 (upval)
            -- upvalues: FFlagAXTabGroupScrollOnlyWhenClipped (upval), u73 (ref)
            local current = u89.current

            if current then
                u85(ReactOtter.instant(current.CanvasPosition.X))
                u85(makeOtterSpringValue(0, u53))

                if FFlagAXTabGroupScrollOnlyWhenClipped and u73 then
                    u73.current = 0
                end
            end
        end,
        {}
    )

    local function onMouseEnter()
        -- Line: 245
        -- upvalues: FFlagAXCategoryMenuVisualFixes (upval), u65 (ref), u51 (val), makeOtterSpringValue (upval)
        -- upvalues: u53 (upval), u56 (val)
        if FFlagAXCategoryMenuVisualFixes and not u65 then
            return
        end

        u51(makeOtterSpringValue(1, u53))
        u56(true)
    end

    local function onMouseLeave()
        -- Line: 253
        -- upvalues: FFlagAXCategoryMenuVisualFixes (upval), u65 (ref), u51 (val), makeOtterSpringValue (upval)
        -- upvalues: u53 (upval), u56 (val)
        if FFlagAXCategoryMenuVisualFixes and not u65 then
            return
        end

        u51(makeOtterSpringValue(0, u53))
        u56(false)
    end

    if FFlagAXCategoryMenuVisualFixes then
        local v13 = {u65}
        React.useEffect(
            function() -- Line: 264; upvalues: u65 (ref), u51 (val), ReactOtter (upval), u56 (val)
                if not u65 then
                    u51(ReactOtter.instant(0))
                    u56(false)
                end
            end,
            v13
        )
    end

    local function onCanvasChanged(a1)
        -- Line: 272
        -- upvalues: u38 (val), makeOtterSpringValue (upval), u53 (upval), u42 (val)
        -- types: a1: userdata
        local v1 = if not (0 < a1.CanvasPosition.X) then 0 else 1
        u38(makeOtterSpringValue(v1, u53))

        local v2 = if not (a1.AbsoluteSize.X
            < a1.AbsoluteCanvasSize.X - a1.CanvasPosition.X) then
            0
        else
            1
        u42(makeOtterSpringValue(v2, u53))
    end

    local function onSizeChanged(a1) -- Line: 279; upvalues: u47 (val); types: a1: userdata
        u47(a1.AbsoluteSize.X)
    end

    React.useEffect(
        function() -- Line: 283; upvalues: u89 (val), u38 (val), ReactOtter (upval), u42 (val)
            local current = u89.current

            if current then
                local v1 = if not (0 < current.CanvasPosition.X) then 0 else 1
                u38(ReactOtter.instant(v1))

                local v2 = if not (current.AbsoluteSize.X
                    < current.AbsoluteCanvasSize.X - current.CanvasPosition.X) then
                    0
                else
                    1
                u42(ReactOtter.instant(v2))
            end
        end,
        {}
    )

    if FFlagAXCategoryMenuVisualFixes then
        local u210 = React.useCallback(
            function(a1)
                -- Line: 298
                -- upvalues: u89 (val), u85 (val), ReactOtter (upval), makeOtterSpringValue (upval), u53 (upval)
                -- upvalues: FFlagAXTabGroupScrollOnlyWhenClipped (upval), u73 (ref)
                -- types: a1: number
                local current = u89.current

                if current then
                    u85(ReactOtter.instant(current.CanvasPosition.X))
                    u85(makeOtterSpringValue(a1, u53))

                    if FFlagAXTabGroupScrollOnlyWhenClipped and u73 then
                        u73.current = a1
                    end
                end
            end,
            {}
        )
        local u215 = React.useCallback(
            function(a1)
                -- Line: 310
                -- upvalues: u89 (val), u85 (val), ReactOtter (upval), FFlagAXTabGroupScrollOnlyWhenClipped (upval)
                -- upvalues: u73 (ref)
                -- types: a1: number
                if u89.current then
                    u85(ReactOtter.instant(a1))

                    if FFlagAXTabGroupScrollOnlyWhenClipped and u73 then
                        u73.current = nil
                    end
                end
            end,
            {}
        )
        v1 = if not FFlagAXTabGroupScrollOnlyWhenClipped then {u210, u215} else {u210, u215, u34}

        React.useImperativeHandle(
            a1.controllerRef,
            function() -- Line: 322; upvalues: u210 (val), u215 (val), u89 (val), u73 (ref), u34 (val)
                return {
                    scrollToOffset = u210,
                    setOffset = u215,
                    getScrollingFrame = function() -- Line: 326; upvalues: u89 (upval)
                        return u89.current
                    end,
                    getScrollTarget = function() -- Line: 329; upvalues: u73 (upval)
                        if u73 then
                            return u73.current
                        end

                        return nil
                    end,
                    getObscuredEdgeInset = function() -- Line: 332; upvalues: u34 (upval)
                        return u34 * 2
                    end,
                }
            end,
            v1
        )
    end

    local Size_1000 = v2.Size.Size_1000
    local v14 = getFixedTabHeight(v2)
    local v15 = Size_150 + v14 + v3
    local createElement = React.createElement
    v1 = {BorderSizePixel = 0}
    local v16 = if not FFlagAXCategoryMenuVisualFixes then
        UDim2.fromScale(1, 0)
    else
        UDim2.new(1, 0, 0, Size_1000)
    v1.Size = v16
    v1.AutomaticSize = if not FFlagAXCategoryMenuVisualFixes then
        Enum.AutomaticSize.Y
    else
        Enum.AutomaticSize.None
    v1.ClipsDescendants = if not FFlagAXCategoryMenuVisualFixes then nil else false
    v1.BackgroundTransparency = BackgroundTransparency
    v1.BackgroundColor3 = BackgroundColor3
    v1.LayoutOrder = a1.LayoutOrder
    v1.ZIndex = a1.ZIndex
    v1.Position = a1.Position
    v1.ref = a2
    v16 = {}
    local createElement_2 = React.createElement
    local v17 = {ClipsDescendants = true}
    local v18 = if not FFlagAXCategoryMenuVisualFixes then
        UDim2.fromScale(1, 0)
    else
        UDim2.new(1, 0, 0, v15)
    v17.Size = v18
    v17.Position = if not FFlagAXCategoryMenuVisualFixes then nil else UDim2.fromOffset(0, -Size_150)
    v17.AutomaticSize = if not FFlagAXCategoryMenuVisualFixes then
        Enum.AutomaticSize.Y
    else
        Enum.AutomaticSize.None
    v17.Selectable = false
    v17.CanvasSize = UDim2.fromScale(1, 0)
    v17.AutomaticCanvasSize = Enum.AutomaticSize.XY
    v17.ScrollBarThickness = 0
    v17.BackgroundTransparency = 1
    v17.BorderSizePixel = 0
    v17.ElasticBehavior = if not FFlagAXCategoryMenuVisualFixes then
        Enum.ElasticBehavior.Always
    else
        Enum.ElasticBehavior.Never
    v17.ScrollingDirection = Enum.ScrollingDirection.X
    v17.CanvasPosition = v6
    v17[React.Change.AbsoluteSize] = onSizeChanged
    v17[React.Change.CanvasSize] = onCanvasChanged
    v17[React.Change.AbsoluteCanvasSize] = onCanvasChanged
    v17[React.Change.CanvasPosition] = onCanvasChanged
    v17[React.Event.MouseEnter] = onMouseEnter
    v17[React.Event.MouseLeave] = onMouseLeave
    v17.ref = u89
    v16.ScrollingFrame = createElement_2(
        "ScrollingFrame",
        v17,
        if not FFlagAXCategoryMenuVisualFixes then
            React.createElement(React.Fragment, nil, a1.children)
        else
            {
                FocusCursorInset = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, Size_150),
                        PaddingBottom = UDim.new(0, v3),
                        PaddingLeft = UDim.new(0, Size_150),
                        PaddingRight = UDim.new(0, Size_150),
                    }
                ),
                Content = React.createElement(React.Fragment, nil, a1.children),
            }
    )
    local createElement_4 = React.createElement
    v17 = {
        ZIndex = 2,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = BackgroundColor3,
    }
    v18 = {
        Gradient = React.createElement(
            "UIGradient",
            {Transparency = v8}
        ),
    }
    local createElement_6 = React.createElement
    local v19 = {BackgroundTransparency = 1}
    local v20 = if not FFlagAXCategoryMenuVisualFixes then
        UDim2.fromScale(0, 0.5)
    else
        UDim2.new(0, 0, 0, v14 / 2)
    v19.Position = v20
    v19.AnchorPoint = Vector2.new(0, 0.5)
    v19.AutomaticSize = Enum.AutomaticSize.XY
    v19.GroupTransparency = u140
    v19.Visible = v9
    v18.LeftButton = createElement_6(
        View,
        v19,
        React.createElement(
            IconButton,
            {isDisabled = not v4, size = InputSize.Small, icon = u54, onActivated = v12}
        )
    )
    local createElement_8 = React.createElement
    v19 = {BackgroundTransparency = 1}
    v20 = if not FFlagAXCategoryMenuVisualFixes then
        UDim2.fromScale(1, 0.5)
    else
        UDim2.new(1, 0, 0, v14 / 2)
    v19.Position = v20
    v19.AnchorPoint = Vector2.new(1, 0.5)
    v19.AutomaticSize = Enum.AutomaticSize.XY
    v19.GroupTransparency = u134
    v19.Visible = v10
    v18.RightButton = createElement_8(
        View,
        v19,
        React.createElement(
            IconButton,
            {isDisabled = not v4, size = InputSize.Small, icon = u57, onActivated = v11}
        )
    )
    v16.OverlayFrame = createElement_4("Frame", v17, v18)

    return (createElement("Frame", v1, v16))
end)