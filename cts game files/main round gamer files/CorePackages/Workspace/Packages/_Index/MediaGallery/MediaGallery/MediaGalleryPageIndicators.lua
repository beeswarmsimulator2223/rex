-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.MediaGalleryPageIndicators
-- Decompile time: 10.14 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)

require(Parent.ReactOtter)
require(Parent.AppCommonLib)

local useTokens = require(Parent.Foundation).Hooks.useTokens
local useIndicatorScrollAnimation = require(MediaGallery.Hooks.useIndicatorScrollAnimation)
local MAX_VISIBLE_INDICATORS = (require(MediaGallery.MediaGalleryConstants)).MAX_VISIBLE_INDICATORS
local FFlagLuaAppMediaGalleryPageIndicatorOpacity = (require(Parent.SharedFlags)).FFlagLuaAppMediaGalleryPageIndicatorOpacity

local function getDotAnchorPointAtIndex(a1, a2, a3) -- Line: 33; types: a1: number, a2: number, a3: number
    if a3 < a2 then
        if a1 == a2 then
            return Vector2.new(1, 0.5)
        end

        if a1 == a3 then
            return Vector2.new(0, 0.5)
        end

        return Vector2.new(0.5, 0.5)
    end

    if a2 < a3 then
        if a1 == a2 then
            return Vector2.new(0, 0.5)
        end

        if a1 == a3 then
            return Vector2.new(1, 0.5)
        end
    end

    return Vector2.new(0.5, 0.5)
end

local function getDotPositionAtIndex(a1, a2, a3) -- Line: 51; types: a1: number, a2: number, a3: number
    if a3 < a2 then
        if a1 == a2 then
            return UDim2.fromScale(1, 0.5)
        end

        if a1 == a3 then
            return UDim2.fromScale(0, 0.5)
        end

        return UDim2.fromScale(0.5, 0.5)
    end

    if a2 < a3 then
        if a1 == a2 then
            return UDim2.fromScale(0, 0.5)
        end

        if a1 == a3 then
            return UDim2.fromScale(1, 0.5)
        end
    end

    return UDim2.fromScale(0.5, 0.5)
end

return React.memo(function(a1)
    -- Line: 69
    -- upvalues: useTokens (val), FFlagLuaAppMediaGalleryPageIndicatorOpacity (val), useIndicatorScrollAnimation (val)
    -- upvalues: MAX_VISIBLE_INDICATORS (val), React (val), getDotAnchorPointAtIndex (val), getDotPositionAtIndex (val)
    -- types: a1: table
    local v1 = useTokens()
    local Size_100 = v1.Size.Size_100
    local Size_150 = v1.Size.Size_150
    local Size_200 = v1.Size.Size_200
    local Size_600 = if not FFlagLuaAppMediaGalleryPageIndicatorOpacity then
        v1.Size.Size_800
    else
        v1.Size.Size_600
    local Size_150_2 = if not FFlagLuaAppMediaGalleryPageIndicatorOpacity then
        v1.Padding.Small
    else
        v1.Size.Size_150
    local Muted = v1.DarkMode.Content.Muted
    local Emphasis = v1.DarkMode.Content.Emphasis
    local White = if not FFlagLuaAppMediaGalleryPageIndicatorOpacity then
        nil
    else
        v1.Color.Extended.White
    local u47 = useIndicatorScrollAnimation({
        numberOfItems = a1.numberOfItems,
        startIndex = a1.startIndex,
        scrolledSignal = a1.mediaGalleryScrolledSignal,
        useSpring = a1.useSpring,
        springConfig = a1.springConfig,
        indicatorSize = Size_200,
        indicatorPadding = Size_150_2,
    })
    local u51 = math.min(a1.numberOfItems, MAX_VISIBLE_INDICATORS)
    local v2 = {u51, Size_200, Size_150_2, Size_600}
    local v3 = React.useMemo(
        function() -- Line: 100; upvalues: u51 (val), Size_200 (val), Size_150_2 (val), Size_600 (val)
            return (u51 - 1) * (Size_200 + Size_150_2) + Size_600
        end,
        v2
    )
    local u67 = React.useRef({})
    local useCallback = React.useCallback
    local v4 = {
        a1.numberOfItems,
        u51,
        u47.firstVisibleIndex,
        u47.currentItemIndex,
        Size_100,
        Size_150,
        Size_200,
        Size_600,
    }
    local u86 = useCallback(
        function(a1_2)
            -- Line: 107
            -- upvalues: u47 (val), u51 (val), a1 (val), Size_600 (val), Size_200 (val), Size_100 (val), Size_150 (val)
            -- types: a1_2: number
            local v1 = math.min(u47.firstVisibleIndex + u51 - 1, a1.numberOfItems)
            local v2 = 1 < u47.firstVisibleIndex
            local v3 = v1 < a1.numberOfItems

            if a1_2 == u47.currentItemIndex then
                return UDim2.fromOffset(Size_600, Size_200)
            end

            if v2 then
                if a1_2 < u47.firstVisibleIndex then
                    return UDim2.fromOffset(0, 0)
                end

                if a1_2 == u47.firstVisibleIndex then
                    return UDim2.fromOffset(Size_100, Size_100)
                end

                if a1_2 == u47.firstVisibleIndex + 1 then
                    return UDim2.fromOffset(Size_150, Size_150)
                end
            end

            if v3 then
                if v1 < a1_2 then
                    return UDim2.fromOffset(0, 0)
                end

                if a1_2 == v1 then
                    return UDim2.fromOffset(Size_100, Size_100)
                end

                if a1_2 == v1 - 1 then
                    return UDim2.fromOffset(Size_150, Size_150)
                end
            end

            return UDim2.fromOffset(Size_200, Size_200)
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v5 = {}
    local numberOfItems_2 = a1.numberOfItems
    local currentItemProgressBinding = a1.currentItemProgressBinding
    local previousItemIndex = u47.previousItemIndex
    local currentItemIndex = u47.currentItemIndex
    local animationProgressBinding = u47.animationProgressBinding
    v5[1] = numberOfItems_2
    v5[2] = currentItemProgressBinding
    v5[3] = previousItemIndex
    v5[4] = currentItemIndex
    v5[5] = u86
    v5[6] = Size_200
    v5[7] = Size_600
    v5[8] = Muted
    v5[9] = Emphasis
    v5[10] = animationProgressBinding
    v5[11] = if not FFlagLuaAppMediaGalleryPageIndicatorOpacity then nil else White
    local v6 = useMemo_2(
        function()
            -- Line: 152
            -- upvalues: a1 (val), u67 (val), u86 (val), FFlagLuaAppMediaGalleryPageIndicatorOpacity (upval)
            -- upvalues: Muted (val), u47 (val), White (val), React (upval), Size_600 (val), Size_200 (val)
            -- upvalues: getDotAnchorPointAtIndex (upval), getDotPositionAtIndex (upval), Emphasis (val)
            local White_20, createElement, createElement_2, v1, v2, v3, v4, v5
            local v6 = {}
            local numberOfItems = a1.numberOfItems

            for i = 1, numberOfItems do
                local u10 = u67.current[i]
                local u13 = u86(i)
                White_20 = if FFlagLuaAppMediaGalleryPageIndicatorOpacity then
                    if i == u47.currentItemIndex then
                        if not a1.currentItemProgressBinding then White.White_100 else Muted
                    else
                        White.White_20
                else
                    Muted
                v5 = "Indicator" .. i
                createElement = React.createElement
                v1 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromOffset(if i ~= u47.currentItemIndex then Size_200 else Size_600, Size_200),
                    LayoutOrder = i,
                }
                v2 = {}
                createElement_2 = React.createElement
                v3 = {
                    BorderSizePixel = 0,
                    AnchorPoint = getDotAnchorPointAtIndex(i, u47.previousItemIndex, u47.currentItemIndex),
                    Position = getDotPositionAtIndex(i, u47.previousItemIndex, u47.currentItemIndex),
                }
                v3.Size = u47.animationProgressBinding:map(function(a1)
                    -- Line: 191
                    -- upvalues: u10 (val), u13 (val)
                    -- types: a1: number
                    if u10 == nil then
                        return u13
                    end

                    return u10:Lerp(u13, a1)
                end)
                v3.BackgroundColor3 = White_20.Color3
                v3.BackgroundTransparency = White_20.Transparency
                v4 = {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                }
                v4.ProgressBar = if i ~= u47.currentItemIndex
                    or not a1.currentItemProgressBinding then
                    nil
                else
                    React.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = a1.currentItemProgressBinding:map(function(a1)
                                -- Line: 209
                                -- upvalues: Size_200 (upval), Size_600 (upval)
                                -- types: a1: number
                                return UDim2.fromOffset(Size_200 + a1 * (Size_600 - Size_200), Size_200)
                            end),
                            BackgroundColor3 = Emphasis.Color3,
                            BackgroundTransparency = Emphasis.Transparency,
                        },
                        {
                            UICorner = React.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(1, 0)}
                            ),
                        }
                    )
                v2.Dot = createElement_2("Frame", v3, v4)
                v6[v5] = (createElement("Frame", v1, v2))
            end

            return v6
        end,
        v5
    )
    local useEffect = React.useEffect
    local v7 = {a1.numberOfItems, u86}

    useEffect(
        function() -- Line: 246; upvalues: a1 (val), u67 (val), u86 (val)
            local numberOfItems = a1.numberOfItems

            for i = 1, numberOfItems do
                u67.current[i] = (u86(i))
            end
        end,
        v7
    )

    return React.createElement(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ScrollingEnabled = false,
            ScrollBarThickness = 0,
            Selectable = false,
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            Size = UDim2.fromOffset(v3, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = a1.ZIndex,
            ScrollingDirection = Enum.ScrollingDirection.X,
            CanvasSize = UDim2.fromOffset(0, Size_200),
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            CanvasPosition = u47.canvasPositionBinding,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, Size_150_2),
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Items = React.createElement(
                React.Fragment,
                {},
                v6
            ),
        }
    )
end)