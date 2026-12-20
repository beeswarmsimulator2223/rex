-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Components.Carousel.Carousel
-- Decompile time: 11.60 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Otter = require(Parent.Otter)
local tutils = require(Parent.tutils)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local getIconSize = UIBlox.App.ImageSet.getIconSize
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Interactable = UIBlox.Core.Control.Interactable
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local u51 = Images["icons/actions/cycleLeft"]
local u52 = Images["icons/actions/cycleRight"]
local u53 = {frequency = 2, dampingRatio = 0.9, restingPositionLimit = 0.5, restingVelocityLimit = 0.1}

function getMaxNumOfItemsVisible(a1) -- Line: 49; types: a1: table
    return (math.floor((a1.absoluteWidth + a1.itemPadding) / (a1.itemWidth + a1.itemPadding)))
end

function CarouselScrollButton(a1)
    -- Line: 60
    -- upvalues: useTokens (val), React (val), Interactable (val), ImageSetLabel (val), getIconSize (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        AutoButtonColor = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v1.Color.OverMedia.OverMedia_0.Color3,
        BackgroundTransparency = v1.Color.OverMedia.OverMedia_0.Transparency,
        BorderSizePixel = 0,
    }
    v2[React.Event.Activated] = a1.onActivate

    return createElement(
        Interactable,
        v2,
        {
            CarouselScrollButtonIcon = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(getIconSize(IconSize.Medium), getIconSize(IconSize.Medium)),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = a1.icon,
                    ImageColor3 = v1.Color.ActionStandard.Foreground.Color3,
                    ImageTransparency = v1.Color.ActionStandard.Foreground.Transparency,
                }
            ),
        }
    )
end

function Carousel(a1)
    -- Line: 83
    -- upvalues: useTokens (val), Responsive (val), React (val), Otter (val), UserGameSettings (val), u53 (val)
    -- upvalues: tutils (val), Foundation (val), u51 (val), u52 (val)
    -- types: a1: table
    local v1 = useTokens()
    local u5 = Responsive.useLastInput()
    local u9, u10 = React.useState(false)
    local u14, u15 = React.useState(false)
    local u19, u20 = React.useState(0)
    local u24, u25 = React.useState(0)
    local u29, u30 = React.useState(0)
    local v2 = React.useRef(nil)
    local u38 = React.useRef(nil)
    local u45 = React.useRef(Otter.createSingleMotor(0))
    local u50 = React.useCallback(
        function(a1) -- Line: 98; upvalues: u30 (val)
            u30(a1.AbsoluteSize.X)
        end,
        {}
    )
    local useMemo = React.useMemo
    local v3 = {a1.children, u50}
    local u57 = useMemo(
        function() -- Line: 106; upvalues: a1 (val), React (upval), u50 (val)
            local createElement, v1
            local children = a1.children or {}
            local v2 = {}
            local v3 = false
            local v4 = nil
            local v5 = nil

            for i, j in children, v4, v5 do
                if v3 then
                    v2[i] = j
                else
                    createElement = React.createElement
                    v1 = {
                        Size = UDim2.fromOffset(0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        [React.Change.AbsoluteSize] = u50,
                    }
                    v1.LayoutOrder = if not j.props then
                        1
                    else
                        if not j.props.LayoutOrder then 1 else j.props.LayoutOrder
                    v2[i] = (createElement("Frame", v1, j))
                    v3 = true
                end
            end

            return v2
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {u29, a1.itemPadding}
    local u64 = useCallback_2(
        function() -- Line: 128; upvalues: u38 (val), u29 (val), a1 (val)
            local current = u38.current
            local v1 = 1

            if current and 0 < current.CanvasPosition.X then
                v1 = math.floor(current.CanvasPosition.X / (u29 + a1.itemPadding)) + 1
            end

            return v1
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {u29, a1.itemPadding}
    local u71 = useCallback_3(
        function(a1_2) -- Line: 137; upvalues: u29 (val), a1 (val); types: a1_2: number
            return (a1_2 - 1) * u29 + (a1_2 - 1) * a1.itemPadding
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {a1.isScrollingDisabled, u14, u71}
    local u79 = useCallback_4(
        function(a1_2)
            -- Line: 144
            -- upvalues: a1 (val), u14 (val), u38 (val), u71 (val), UserGameSettings (upval), u15 (val), u45 (val)
            -- upvalues: Otter (upval), u53 (upval)
            -- types: a1_2: number
            if not a1.isScrollingDisabled and not u14 and u38.current then
                local current = u38.current
                local X = current.CanvasPosition.X
                local v1 = u71(a1_2)

                if UserGameSettings.ReducedMotion then
                    current.CanvasPosition = Vector2.new(v1, 0)
                    u15(false)

                    return
                end

                if u45.current then
                    u45.current:destroy()
                end

                u45.current = Otter.createSingleMotor(X)
                u45.current:onStep(function(a1) -- Line: 163; upvalues: u15 (upval), current (val)
                    u15(true)

                    current.CanvasPosition = Vector2.new(a1, 0)
                end)

                u45.current:onComplete(function() -- Line: 167; upvalues: u15 (upval)
                    u15(false)
                end)

                local v2 = u53
                u45.current:setGoal((Otter.spring(v1, v2)))
            end
        end,
        v6
    )
    local v7 = {u14, u79, u57}
    local u87 = React.useCallback(
        function(a1) -- Line: 174; upvalues: u14 (val), tutils (upval), u57 (val), u79 (val); types: a1: number
            if u14 then
                return
            end

            u79((math.max(1, (math.min(a1, (tutils.fieldCount(u57)))))))
        end,
        v7
    )
    local useCallback_6 = React.useCallback
    local v8 = {u29, a1.itemPadding}
    v6 = useCallback_6(
        function(a1_2) -- Line: 183; upvalues: u20 (val), u25 (val), u29 (val), a1 (val); types: a1_2: userdata
            u20(a1_2.AbsoluteSize.X)

            u25(
                getMaxNumOfItemsVisible({
                    itemWidth = u29,
                    itemPadding = a1.itemPadding,
                    absoluteWidth = a1_2.AbsoluteSize.X,
                })
            )
        end,
        v8
    )
    local v9 = {u87, u64, u24}
    v7 = React.useCallback(
        function() -- Line: 192; upvalues: u64 (val), u87 (val), u24 (val)
            u87(u64() - u24)
        end,
        v9
    )
    local v10 = {u87, u64, u24}
    v8 = React.useCallback(
        function() -- Line: 197; upvalues: u64 (val), u87 (val), u24 (val)
            u87(u64() + u24)
        end,
        v10
    )
    local v11 = {u5}
    v9 = React.useCallback(
        function(a1) -- Line: 202; upvalues: u5 (val), Responsive (upval), Foundation (upval), u10 (val)
            if u5 == Responsive.Input.Pointer then
                if a1 == Foundation.Enums.ControlState.Default then
                    u10(false)
                    return
                end

                if a1 == Foundation.Enums.ControlState.Hover then
                    u10(true)
                end
            end
        end,
        v11
    )

    React.useEffect(
        function() -- Line: 212; upvalues: u45 (val)
            return function() -- Line: 213; upvalues: u45 (upval)
                if u45.current then
                    u45.current:destroy()
                end
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v12 = {u19, u29, a1.itemPadding}

    useEffect_2(
        function() -- Line: 220; upvalues: u25 (val), u29 (val), a1 (val), u19 (val)
            u25(
                getMaxNumOfItemsVisible({itemWidth = u29, itemPadding = a1.itemPadding, absoluteWidth = u19})
            )
        end,
        v12
    )

    v12 = {u9, u14}
    v10 = React.useMemo(
        function() -- Line: 228; upvalues: u38 (val), u9 (val)
            local current = u38.current

            if current then
                return u9 and 0 < current.CanvasPosition.X
            end

            return false
        end,
        v12
    )
    local v13 = {u9, u19, u14}
    v11 = React.useMemo(
        function() -- Line: 236; upvalues: u38 (val), u19 (val), u9 (val)
            local current = u38.current

            if not current then
                return false
            end

            local v1 = current.AbsoluteCanvasSize.X <= current.CanvasPosition.X + u19

            return u9 and not v1
        end,
        v13
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v14 = {
        tag = "size-full-0 auto-y clip position-top-left",
        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        backgroundStyle = v1.Color.None,
        ref = v2,
        onStateChanged = v9,
        onAbsoluteSizeChanged = v6,
    }
    local v15 = {
        CarouselLeftMargin = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Position = UDim2.fromScale(0, 0),
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.new(0, v1.Size.Size_1000, 1, 0),
            },
            {
                ScrollLeftButton = if not v10 then
                    nil
                else
                    React.createElement(
                        CarouselScrollButton,
                        {icon = u51, onActivate = v7}
                    ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v16 = {
        Size = UDim2.new(1, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        BackgroundTransparency = 1,
        ClipsDescendants = false,
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
        ScrollingEnabled = not a1.isScrollingDisabled and not u14,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ElasticBehavior = Enum.ElasticBehavior.Always,
        Selectable = false,
    }
    v16[React.Change.CanvasPosition] = a1.onChangeCanvasPosition

    function v16.ref(a1_2) -- Line: 282; upvalues: u38 (val), a1 (val)
        if a1_2 then
            u38.current = a1_2
            a1.scrollingFrameRef = a1_2
        end
    end

    v15.CarouselScrollingFrame = createElement_4(
        "ScrollingFrame",
        v16,
        {
            React.createElement(
                React.Fragment,
                nil,
                {
                    CarouselListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            Padding = UDim.new(0, a1.itemPadding),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    CarouselPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, a1.carouselMargin),
                            PaddingRight = UDim.new(0, a1.carouselMargin),
                        }
                    ),
                    CarouselContent = React.createElement(React.Fragment, nil, u57),
                }
            ),
        }
    )
    v15.CarouselRightMargin = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0),
            Size = UDim2.new(0, v1.Size.Size_1000, 1, 0),
        },
        {
            ScrollRightButton = if not v11 then
                nil
            else
                React.createElement(
                    CarouselScrollButton,
                    {icon = u52, onActivate = v8}
                ),
        }
    )

    return createElement(View, v14, v15)
end

return Carousel