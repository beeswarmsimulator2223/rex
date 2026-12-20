-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.AppShortcut.IconWithHoldAnimation
-- Decompile time: 9.12 ms

local Parent = script:FindFirstAncestor("AppShortcutBar").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local isBuilderIcon = Foundation.Utility.isBuilderIcon
local useTokens = Foundation.Hooks.useTokens
local Icon = Foundation.Icon

local function useAnimationValues(a1) -- Line: 35; upvalues: React (val), Motion (val)
    local u5 = React.useMemo(
        function() -- Line: 36; upvalues: Motion (upval)
            return {
                initial = Motion.createState(
                    {scale = 1, ringScale = 1},
                    {default = Motion.transition({duration = 0.2})}
                ),
                target = Motion.createState(
                    {scale = 0.8, ringScale = 1.15},
                    {default = Motion.transition({duration = 0.3})}
                ),
            }
        end,
        {}
    )
    local v1, u10 = Motion.useMotion(u5.initial)
    local v2 = {a1, u10, u5}

    React.useEffect(
        function() -- Line: 55; upvalues: u10 (val), a1 (val), u5 (val)
            u10(if not a1 then u5.initial else u5.target)
        end,
        v2
    )

    return v1
end

local function CircularProgress(a1) -- Line: 62; upvalues: useTokens (val), React (val); types: a1: table
    local u2 = useTokens()
    local size = a1.size
    local progress = a1.progress
    local v1 = {u2}
    local v2 = React.useMemo(
        function() -- Line: 67; upvalues: u2 (val)
            return NumberSequence.new({
                NumberSequenceKeypoint.new(0, u2.Color.Content.Emphasis.Transparency),
                NumberSequenceKeypoint.new(0.4999, u2.Color.Content.Emphasis.Transparency),
                NumberSequenceKeypoint.new(0.5, 0.5),
                (NumberSequenceKeypoint.new(1, 0.5)),
            })
        end,
        v1
    )
    local v3 = {u2}
    local v4 = React.useMemo(
        function() -- Line: 76; upvalues: u2 (val)
            return ColorSequence.new({
                ColorSequenceKeypoint.new(0, u2.Color.Content.Emphasis.Color3),
                ColorSequenceKeypoint.new(0.4999, u2.Color.Content.Emphasis.Color3),
                ColorSequenceKeypoint.new(0.5, u2.Color.Content.Muted.Color3),
                (ColorSequenceKeypoint.new(1, u2.Color.Content.Muted.Color3)),
            })
        end,
        v3
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size},
        {
            Left = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Size = UDim2.fromScale(0.5, 1),
                },
                {
                    Image = React.createElement(
                        "ImageLabel",
                        {
                            Image = "rbxasset://textures/ui/Controls/RadialFill@3x.png",
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(2, 1),
                        },
                        {
                            Gradient = React.createElement(
                                "UIGradient",
                                {
                                    Transparency = v2,
                                    Color = v4,
                                    Rotation = React.useMemo(
                                        function() -- Line: 85; upvalues: progress (val)
                                            if progress then
                                                return (progress:map(function(a1) -- Line: 87; types: a1: number
                                                    return (math.clamp(a1 * 360, 180, 360))
                                                end))
                                            end

                                            return 180
                                        end,
                                        {progress}
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
            Right = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Size = UDim2.fromScale(0.5, 1),
                    Position = UDim2.fromScale(0.5, 0),
                },
                {
                    Image = React.createElement(
                        "ImageLabel",
                        {
                            Image = "rbxasset://textures/ui/Controls/RadialFill@3x.png",
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(2, 1),
                            Position = UDim2.fromScale(-1, 0),
                        },
                        {
                            Gradient = React.createElement(
                                "UIGradient",
                                {
                                    Transparency = v2,
                                    Color = v4,
                                    Rotation = React.useMemo(
                                        function() -- Line: 93; upvalues: progress (val)
                                            if progress then
                                                return (progress:map(function(a1) -- Line: 95; types: a1: number
                                                    return (math.clamp(a1 * 360, 0, 180))
                                                end))
                                            end

                                            return 0
                                        end,
                                        {progress}
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

function IconWithHoldAnimation(a1)
    -- Line: 144
    -- upvalues: useAnimationValues (val), React (val), useTokens (val), CircularProgress (val), isBuilderIcon (val)
    -- upvalues: Icon (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local size = a1.size
    local position = a1.position
    local anchorPoint = a1.anchorPoint
    local progress = a1.progress
    local icon = a1.icon
    local iconSize = a1.iconSize
    local v1 = useAnimationValues(progress)
    local v2, u15 = React.useBinding(iconSize)
    local v3 = {iconSize}

    React.useEffect(
        function() -- Line: 156; upvalues: u15 (val), iconSize (val)
            u15(iconSize)
        end,
        v3
    )

    local Default = useTokens().Color.Content.Default
    local createElement = React.createElement
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
    }
    local v6 = {
        UIScale = React.createElement(
            "UIScale",
            {Scale = v1.scale}
        ),
        RingFrame = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
            },
            {
                RingScale = React.createElement(
                    "UIScale",
                    {Scale = v1.ringScale}
                ),
                Progress = React.createElement(
                    CircularProgress,
                    {size = UDim2.fromScale(1, 1), progress = progress}
                ),
            }
        ),
    }
    local createElement_7 = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
    }
    local v8 = {}
    local v9 = if isBuilderIcon(icon) then
        React.createElement(
            Icon,
            {
                name = icon,
                size = v2,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
            }
        )
    else
        React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Image = icon,
                ImageColor3 = Default.Color3,
                ImageTransparency = Default.Transparency,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(iconSize, iconSize),
            }
        )
    v8.Icon = v9
    v6.IconFrame = createElement_7("Frame", v7, v8)
    v4.AnimationFrame = createElement_2("Frame", v5, v6)

    return createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = layoutOrder,
            Size = size,
            Position = position,
            AnchorPoint = anchorPoint,
        },
        v4
    )
end

return IconWithHoldAnimation