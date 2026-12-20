-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.Cursors.Cursor
-- Decompile time: 6.01 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local FoundationImages = require(Parent.FoundationImages)
local React = require(Parent.React)
local Images = FoundationImages.Images
local CursorComponent = require(script.Parent.Parent.CursorComponent)
local CursorType = require(Foundation.Enums.CursorType)

require(Foundation.Enums.ColorNamespace)

local useTokens = require(Foundation.Providers.Style.useTokens)
local Components = script.Parent.Parent.Parent.Parent.Components
local getScaledSlice = require(Components.Image.ImageSet.getScaledSlice)
local u43 = {}
u43[CursorType.BulletUp] = {
    Tag = "SlicedImage",
    Image = "component_assets/bulletUp_17_stroke_3",
    SliceCenter = Rect.new(8, 8, 9, 9),
    InsetAdjustment = Vector2.new(2, 2),
}
u43[CursorType.BulletDown] = {
    Tag = "SlicedImage",
    Image = "component_assets/bulletDown_17_stroke_3",
    SliceCenter = Rect.new(8, 8, 9, 9),
    InsetAdjustment = Vector2.new(2, 2),
}
u43[CursorType.InputFields] = {
    Tag = "SlicedImage",
    Image = "component_assets/circle_22_stroke_3",
    SliceCenter = Rect.new(11, 11, 12, 12),
    InsetAdjustment = Vector2.new(7, 0),
}
u43[CursorType.SelectionCell] = {
    Tag = "SlicedImage",
    Image = "component_assets/square_7_stroke_3",
    Padding = 50,
    SliceCenter = Rect.new(3.5, 3.5, 3.5, 3.5),
    InsetAdjustment = Vector2.new(2, 2),
}
u43[CursorType.SelectedKnob] = {Tag = "FixedSizeImage", Image = "component_assets/circle_42_stroke_3", Size = 42}
u43[CursorType.UnselectedKnob] = {Tag = "FixedSizeImage", Image = "component_assets/circle_52_stroke_3", Size = 52}
u43[CursorType.InputButton] = {Tag = "RoundedImage", Offset = 11, BorderWidth = 3, CornerRadius = UDim.new(0, 11)}
u43[CursorType.RoundedRect] = {Tag = "RoundedImage", Offset = 9, BorderWidth = 3, CornerRadius = UDim.new(0, 8)}
u43[CursorType.RoundedRectNoInset] = {Tag = "RoundedImage", Offset = 0, BorderWidth = 3, CornerRadius = UDim.new(0, 8)}
u43[CursorType.RoundedSlot] = {Tag = "RoundedImage", Offset = 0, BorderWidth = 3, CornerRadius = UDim.new(0, 7)}
u43[CursorType.SkinToneCircle] = {Tag = "RoundedImage", Offset = 0, BorderWidth = 3, CornerRadius = UDim.new(0.5, 0)}
u43[CursorType.SmallPill] = {Tag = "RoundedImage", Offset = 0, BorderWidth = 3, CornerRadius = UDim.new(0, 15)}
u43[CursorType.LargePill] = {Tag = "RoundedImage", Offset = 0, BorderWidth = 3, CornerRadius = UDim.new(0, 26)}
u43[CursorType.Square] = {Tag = "RoundedImage", Offset = 2, BorderWidth = 3, CornerRadius = UDim.new(0, 0)}
u43[CursorType.Toggle] = {Tag = "RoundedImage", Offset = 0, BorderWidth = 3, CornerRadius = UDim.new(0, 13)}

return (React.forwardRef(function(a1, a2)
    -- Line: 140
    -- upvalues: useTokens (val), CursorType (val), React (val), u43 (val), Images (val), getScaledSlice (val)
    -- upvalues: CursorComponent (val)
    -- types: a1: table
    local v1 = useTokens()
    local colorNamespace = a1.colorNamespace

    if a1.cursorType == CursorType.NavHighlight then
        return React.createElement(
            "Frame",
            {
                BorderSizePixel = 1,
                BackgroundTransparency = 0,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 0, 1, -3),
                Size = UDim2.new(1, 0, 0, 3),
                BackgroundColor3 = v1[colorNamespace].Selection.Start.Color3,
                BorderColor3 = v1[colorNamespace].Selection.Start.Color3,
                ref = a2,
            }
        )
    end

    if a1.cursorType == CursorType.Invisible then
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ref = a2}
        )
    end

    local v2 = u43[a1.cursorType]

    if v2.Tag == "FixedSizeImage" then
        local v3 = UDim2.fromOffset(v2.Size, v2.Size)
        return React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Image = Images[v2.Image].Image,
                ImageRectOffset = Images[v2.Image].ImageRectOffset,
                ImageRectSize = Images[v2.Image].ImageRectSize,
                Size = v3,
                Position = UDim2.new(0.5, -v3.X.Offset / 2, 0.5, -v3.Y.Offset / 2),
                ImageColor3 = v1[colorNamespace].Selection.Start.Color3,
                ImageTransparency = v1[colorNamespace].Selection.Start.Transparency,
                ref = a2,
            }
        )
    end

    if v2.Tag ~= "SlicedImage" then
        if v2.Tag == "RoundedImage" then
            return React.createElement(
                CursorComponent,
                {
                    isVisible = a1.isVisible,
                    cornerRadius = v2.CornerRadius,
                    offset = v2.Offset - v2.BorderWidth,
                    borderWidth = v2.BorderWidth,
                    colorNamespace = a1.colorNamespace,
                    ref = a2,
                }
            )
        end

        return nil
    end

    local InsetAdjustment = v2.InsetAdjustment
    local v4 = UDim2.new(1, InsetAdjustment.X * 2, 1, InsetAdjustment.Y * 2)
    local v5 = getScaledSlice(v2.SliceCenter)

    return React.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            Image = Images[v2.Image].Image,
            ImageRectOffset = Images[v2.Image].ImageRectOffset,
            ImageRectSize = Images[v2.Image].ImageRectSize,
            SliceCenter = v5.center,
            SliceScale = v5.scale,
            ScaleType = Enum.ScaleType.Slice,
            Size = v4,
            Position = UDim2.fromOffset(-InsetAdjustment.X, -InsetAdjustment.Y),
            ImageColor3 = v1[colorNamespace].Selection.Start.Color3,
            ImageTransparency = v1[colorNamespace].Selection.Start.Transparency,
            ref = a2,
        },
        {
            Padding = if not v2.Padding then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, v2.Padding),
                        PaddingBottom = UDim.new(0, v2.Padding),
                        PaddingLeft = UDim.new(0, v2.Padding),
                        PaddingRight = UDim.new(0, v2.Padding),
                    }
                ),
        }
    )
end))