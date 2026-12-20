-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.AuthBackgroundContainer
-- Decompile time: 4.23 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Background2026 = (require(AuthCommon.Common.AuthBackgroundConstants)).Background2026

local function renderScrim(a1) -- Line: 44; upvalues: React (val); types: a1: number
    return React.createElement(
        "ImageLabel",
        {
            ZIndex = 2,
            BorderSizePixel = 0,
            Image = "",
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = a1,
        }
    )
end

local function renderImage(a1) -- Line: 57; upvalues: React (val), Foundation (val); types: a1: string
    return React.createElement(
        Foundation.Image,
        {
            BorderSizePixel = 0,
            Image = a1,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ScaleType = Enum.ScaleType.Crop,
        }
    )
end

local function renderGradientFrame(a1, a2, a3, a4)
    -- Line: 68
    -- upvalues: React (val)
    -- types: a1: userdata, a2: number, a3: number, a4: userdata
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = a3,
            Size = UDim2.fromScale(1, a2),
            BackgroundColor3 = a1,
        },
        {
            Gradient = React.createElement(
                "UIGradient",
                {Rotation = 90, Transparency = a4}
            ),
        }
    )
end

local function renderMobileFade(a1, a2)
    -- Line: 82
    -- upvalues: React (val), Foundation (val), renderGradientFrame (val)
    -- types: a1: string, a2: userdata
    return {
        Media = React.createElement(
            Foundation.Image,
            {
                BorderSizePixel = 0,
                Image = a1,
                Size = UDim2.fromScale(1, 0.8870657276995305),
                ScaleType = Enum.ScaleType.Crop,
                imageStyle = {Transparency = 0.2, Color3 = Color3.new(1, 1, 1)},
                backgroundStyle = {Transparency = 0, Color3 = Color3.new(0, 0, 0)},
            }
        ),
        BottomShadow = renderGradientFrame(
            a2,
            0.931924882629108,
            2,
            NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.2418, 1),
                NumberSequenceKeypoint.new(0.8588, 0),
                (NumberSequenceKeypoint.new(1, 0)),
            })
        ),
        NavCover = renderGradientFrame(
            Color3.new(0, 0, 0),
            0.318075117370892,
            3,
            NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.3),
                NumberSequenceKeypoint.new(0.2447, 0.3),
                (NumberSequenceKeypoint.new(1, 0.817)),
            })
        ),
    }
end

return function(a1)
    -- Line: 116
    -- upvalues: Background2026 (val), React (val), renderMobileFade (val), renderImage (val), renderScrim (val)
    -- types: a1: table
    local showImage, v1
    local v2 = Background2026.SCRIM_TRANSPARENCY < 1
    local mobileFadeColor = if not (if a1.showImage == nil then true else a1.showImage) then
        nil
    else
        a1.mobileFadeColor
    local createElement = React.createElement
    local v3 = {Size = UDim2.new(1, 0, 1, 0)}
    v3.BackgroundTransparency = if not showImage then 0 else if mobileFadeColor then 0 else 1
    v3.BackgroundColor3 = mobileFadeColor or a1.fallbackBackgroundColor

    if not mobileFadeColor then
        v1 = {Background = if not showImage then nil else renderImage(Background2026.IMAGE)}
        v1.Scrim = if not showImage then
            nil
        else
            if not v2 then nil else renderScrim(Background2026.SCRIM_TRANSPARENCY)
    else
        v1 = renderMobileFade(Background2026.IMAGE, mobileFadeColor)
    end

    return createElement("Frame", v3, v1)
end