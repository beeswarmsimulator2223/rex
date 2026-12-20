-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.ImageBlurEffect
-- Decompile time: 4.61 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local BlurDirection = require(Parent_2.Enums.BlurDirection)

local function getImageRect(a1, a2) -- Line: 24; upvalues: BlurDirection (val); types: a2: userdata
    local X = a2.X
    local Y = a2.Y

    if a1 == BlurDirection.Up then
        return (Vector2.new(0, 0)), Vector2.new(X, 1)
    end

    if a1 == BlurDirection.Down then
        return (Vector2.new(0, Y - 1)), Vector2.new(X, 1)
    end

    if a1 == BlurDirection.Left then
        return (Vector2.new(0, 0)), Vector2.new(1, Y)
    end

    if a1 == BlurDirection.Right then
        return (Vector2.new(X - 1, 0)), Vector2.new(1, Y)
    end

    return nil
end

local function getGradientRotation(a1) -- Line: 40; upvalues: BlurDirection (val)
    if a1 == BlurDirection.Up then
        return 270
    end

    if a1 == BlurDirection.Down then
        return 90
    end

    if a1 == BlurDirection.Left then
        return 180
    end

    if a1 == BlurDirection.Right then
        return 0
    end

    return nil
end

local function getRadialGradientPosition(a1) -- Line: 54; upvalues: BlurDirection (val)
    if a1 == BlurDirection.Up then
        return UDim2.fromScale(0.5, 1)
    end

    if a1 == BlurDirection.Down then
        return UDim2.fromScale(0.5, 0)
    end

    if a1 == BlurDirection.Left then
        return UDim2.fromScale(1, 0.5)
    end

    if a1 == BlurDirection.Right then
        return UDim2.fromScale(0, 0.5)
    end

    return nil
end

local function getTransparency(a1, a2) -- Line: 68; types: a1: number
    if not a2 then
        return a1
    end

    return a2:map(function(a1_2) -- Line: 76; upvalues: a1 (val)
        return a1 + (1 - a1) * a1_2
    end)
end

return function(a1)
    -- Line: 81
    -- upvalues: getImageRect (val), getRadialGradientPosition (val), React (val), getTransparency (val)
    -- upvalues: BlurDirection (val)
    -- types: a1: table
    local gradientColor = if not a1.gradientColor then
        Color3.new(0, 0, 0)
    else
        a1.gradientColor
    local v1, v2 = getImageRect(a1.direction, a1.imageSize)
    local v3 = getRadialGradientPosition(a1.direction)
    local useMemo = React.useMemo
    local v4 = {a1.transparencyBinding}
    local v5 = useMemo(
        function() -- Line: 86; upvalues: getTransparency (upval), a1 (val)
            return getTransparency(0, a1.transparencyBinding)
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v6 = {a1.transparencyBinding}
    local v7 = useMemo_2(
        function() -- Line: 90; upvalues: getTransparency (upval), a1 (val)
            return getTransparency(0.9, a1.transparencyBinding)
        end,
        v6
    )
    local useMemo_3 = React.useMemo
    local v8 = {a1.transparencyBinding}
    v4 = useMemo_3(
        function() -- Line: 94; upvalues: getTransparency (upval), a1 (val)
            return getTransparency(0.8, a1.transparencyBinding)
        end,
        v8
    )
    local createElement = React.createElement
    local v9 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        AnchorPoint = a1.AnchorPoint,
        Image = a1.image,
        ImageRectOffset = v1,
        ImageRectSize = v2,
        ImageTransparency = v5,
        Position = a1.Position,
        ScaleType = Enum.ScaleType.Crop,
        Size = a1.Size,
        ZIndex = a1.ZIndex,
    }
    local v10 = {}
    local createElement_2 = React.createElement
    local v11 = {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
            (ColorSequenceKeypoint.new(1, gradientColor)),
        }),
    }
    local direction = a1.direction
    v11.Rotation = if direction ~= BlurDirection.Up then
        if direction ~= BlurDirection.Down then
            if direction ~= BlurDirection.Left then
                if direction ~= BlurDirection.Right then nil else 0
            else
                180
        else
            90
    else
        270
    v11.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(0.5, 0.5),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    v10.UIGradient = createElement_2("UIGradient", v11)
    v10.RadialBlur = React.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/shadowblurmask.png",
            ZIndex = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ImageTransparency = v7,
            Position = v3,
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.fromScale(2, 2),
        }
    )
    v10.SoftEdges = React.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/VR/edgeBlur.png",
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ImageTransparency = v4,
            Position = v3,
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.fromScale(1.5, 2),
        }
    )

    return createElement("ImageLabel", v9, v10)
end