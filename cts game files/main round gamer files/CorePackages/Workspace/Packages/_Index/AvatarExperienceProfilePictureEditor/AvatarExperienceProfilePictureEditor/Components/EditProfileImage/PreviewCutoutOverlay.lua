-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.PreviewCutoutOverlay
-- Decompile time: 6.78 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Constants = require(AvatarExperienceProfilePictureEditor.Constants)
local useTokens = Foundation.Hooks.useTokens

local function createCompositionGridLine(a1) -- Line: 22; upvalues: React (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Active = false,
            Size = a1.size,
            Position = a1.position,
            AnchorPoint = a1.anchorPoint,
            BackgroundColor3 = a1.color,
            BackgroundTransparency = a1.transparency,
        }
    )
end

local function buildCompositionGridChildren(a1, a2, a3)
    -- Line: 40
    -- upvalues: React (val)
    -- types: a1: number, a2: userdata, a3: number
    local v1 = Vector2.new(0.5, 0)
    local v2 = Vector2.new(0, 0.5)
    local v3 = UDim2.new(0, a1, 1, 0)
    local v4 = UDim2.new(1, 0, 0, a1)
    local v5 = {}
    local v6 = {
        size = v3,
        position = UDim2.fromScale(0.3333333333333333, 0),
        anchorPoint = v1,
        color = a2,
        transparency = a3,
    }
    v5.VerticalLine1 = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Active = false,
            Size = v6.size,
            Position = v6.position,
            AnchorPoint = v6.anchorPoint,
            BackgroundColor3 = v6.color,
            BackgroundTransparency = v6.transparency,
        }
    )
    v6 = {
        size = v3,
        position = UDim2.fromScale(0.6666666666666666, 0),
        anchorPoint = v1,
        color = a2,
        transparency = a3,
    }
    v5.VerticalLine2 = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Active = false,
            Size = v6.size,
            Position = v6.position,
            AnchorPoint = v6.anchorPoint,
            BackgroundColor3 = v6.color,
            BackgroundTransparency = v6.transparency,
        }
    )
    v6 = {
        size = v4,
        position = UDim2.fromScale(0, 0.3333333333333333),
        anchorPoint = v2,
        color = a2,
        transparency = a3,
    }
    v5.HorizontalLine1 = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Active = false,
            Size = v6.size,
            Position = v6.position,
            AnchorPoint = v6.anchorPoint,
            BackgroundColor3 = v6.color,
            BackgroundTransparency = v6.transparency,
        }
    )
    v6 = {
        size = v4,
        position = UDim2.fromScale(0, 0.6666666666666666),
        anchorPoint = v2,
        color = a2,
        transparency = a3,
    }
    v5.HorizontalLine2 = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Active = false,
            Size = v6.size,
            Position = v6.position,
            AnchorPoint = v6.anchorPoint,
            BackgroundColor3 = v6.color,
            BackgroundTransparency = v6.transparency,
        }
    )

    return v5
end

return function(a1)
    -- Line: 81
    -- upvalues: useTokens (val), Constants (val), React (val), buildCompositionGridChildren (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = math.max(0, (math.floor((a1.width - a1.cutoutSize) / 2 + 0.5)))
    local v3 = math.max(0, a1.height - a1.cutoutTopOffset - a1.cutoutSize)
    local OverMedia_100 = v1.Color.OverMedia.OverMedia_100
    local Color3 = OverMedia_100.Color3
    local v4 = OverMedia_100.Transparency or 0.35
    local Emphasis = v1.Color.Stroke.Emphasis
    local Color3_2 = Emphasis.Color3
    local v5 = Emphasis.Transparency or 0.84
    local v6 = math.max(1, (math.floor(v1.Stroke.Standard + 0.5)))
    local v7 = math.floor(a1.cutoutSize * Constants.CircleCutoutHoleDiameterFraction + 0.5)
    local v8 = math.max(0, (math.floor((a1.cutoutSize - v7) / 2 + 0.5)))
    local v9 = v2 + v8
    local v10 = a1.cutoutTopOffset + v8
    local v11 = v2 + a1.cutoutSize * 0.5
    local v12 = a1.cutoutTopOffset + a1.cutoutSize * 0.5
    local v13 = math.max(1, v7 - v6)

    return React.createElement(
        React.Fragment,
        nil,
        {
            DimTop = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 0, a1.cutoutTopOffset),
                    BackgroundColor3 = Color3,
                    BackgroundTransparency = v4,
                }
            ),
            DimLeft = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 2,
                    Size = UDim2.fromOffset(v2, a1.cutoutSize),
                    Position = UDim2.fromOffset(0, a1.cutoutTopOffset),
                    BackgroundColor3 = Color3,
                    BackgroundTransparency = v4,
                }
            ),
            DimRight = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 2,
                    Size = UDim2.fromOffset(v2, a1.cutoutSize),
                    Position = UDim2.fromOffset(v2 + a1.cutoutSize, a1.cutoutTopOffset),
                    BackgroundColor3 = Color3,
                    BackgroundTransparency = v4,
                }
            ),
            DimBottom = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 0, v3),
                    Position = UDim2.fromOffset(0, a1.cutoutTopOffset + a1.cutoutSize),
                    BackgroundColor3 = Color3,
                    BackgroundTransparency = v4,
                }
            ),
            CompositionGrid = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Active = false,
                    ZIndex = 2,
                    Size = UDim2.fromOffset(v7, v7),
                    Position = UDim2.fromOffset(v9, v10),
                },
                (buildCompositionGridChildren(v6, Color3_2, v5))
            ),
            Cutout = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 3,
                    Image = Constants.CircleCutoutAsset,
                    ImageColor3 = Color3,
                    ImageTransparency = v4,
                    Size = UDim2.fromOffset(a1.cutoutSize, a1.cutoutSize),
                    Position = UDim2.fromOffset(v2, a1.cutoutTopOffset),
                }
            ),
            CutoutBorder = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 4,
                    Size = UDim2.fromOffset(v13, v13),
                    Position = UDim2.fromOffset(v11, v12),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0.5, 0)}
                    ),
                    UIStroke = React.createElement(
                        "UIStroke",
                        {
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            Color = Color3_2,
                            Transparency = v5,
                            Thickness = v6,
                        }
                    ),
                }
            ),
            ProfileFrame = if not a1.frameImage then
                nil
            else
                React.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Active = false,
                        ZIndex = 5,
                        Image = a1.frameImage,
                        Size = UDim2.fromOffset(v7, v7),
                        Position = UDim2.fromOffset(v11, v12),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        ScaleType = Enum.ScaleType.Fit,
                    }
                ),
        }
    )
end