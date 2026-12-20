-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.GuiObjectChildren
-- Decompile time: 3.87 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local AspectRatio = require(Foundation.Components.AspectRatio)
local CornerRadius = require(Foundation.Components.CornerRadius)
local Padding = require(Foundation.Components.Padding)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)

require(Foundation.Components.Types)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), AspectRatio (val), CornerRadius (val), getTestIdTag (val), Padding (val)
    local v1, v2
    local testId = a1.testId
    local v3 = {
        Children = React.createElement(
            React.Fragment,
            {},
            a1.children
        ),
    }
    v3.AspectRatio = if a1.aspectRatio == nil then
        nil
    else
        React.createElement(
            AspectRatio,
            {
                value = a1.aspectRatio,
                testId = if not testId then nil else ("%*--aspect-ratio"):format(testId),
            }
        )
    v3.CornerRadius = if a1.cornerRadius == nil then
        nil
    else
        React.createElement(
            CornerRadius,
            {
                value = a1.cornerRadius,
                testId = if not testId then nil else ("%*--corner-radius"):format(testId),
            }
        )

    if a1.flexItem == nil then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v2 = {
            FlexMode = a1.flexItem.FlexMode,
            GrowRatio = a1.flexItem.GrowRatio,
            ShrinkRatio = a1.flexItem.ShrinkRatio,
            ItemLineAlignment = a1.flexItem.ItemLineAlignment,
        }
        v2[React.Tag] = (getTestIdTag(testId, "flex-item"))
        v1 = createElement_3("UIFlexItem", v2)
    end

    v3.FlexItem = v1

    if a1.layout == nil or a1.layout.FillDirection == nil then
        v1 = nil
    else
        local createElement_4 = React.createElement
        v2 = {
            FillDirection = a1.layout.FillDirection,
            ItemLineAlignment = a1.layout.ItemLineAlignment,
            HorizontalAlignment = a1.layout.HorizontalAlignment,
            HorizontalFlex = a1.layout.HorizontalFlex,
            VerticalAlignment = a1.layout.VerticalAlignment,
            VerticalFlex = a1.layout.VerticalFlex,
            Padding = a1.layout.Padding,
            SortOrder = a1.layout.SortOrder,
            Wraps = a1.layout.Wraps,
        }
        v2[React.Tag] = (getTestIdTag(testId, "list-layout"))
        v1 = createElement_4("UIListLayout", v2)
    end

    v3.ListLayout = v1

    if a1.sizeConstraint == nil then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v2 = {
            MaxSize = a1.sizeConstraint.MaxSize,
            MinSize = a1.sizeConstraint.MinSize,
        }
        v2[React.Tag] = (getTestIdTag(testId, "size-constraint"))
        v1 = createElement_5("UISizeConstraint", v2)
    end

    v3.SizeConstraint = v1
    v3.Padding = if a1.padding == nil then
        nil
    else
        React.createElement(
            Padding,
            {
                value = a1.padding,
                testId = if not testId then nil else ("%*--padding"):format(testId),
            }
        )

    if a1.scale == nil then
        v1 = nil
    else
        local createElement_7 = React.createElement
        v2 = {Scale = a1.scale}
        v2[React.Tag] = (getTestIdTag(testId, "scale"))
        v1 = createElement_7("UIScale", v2)
    end

    v3.Scale = v1

    if a1.stroke == nil then
        v1 = nil
    else
        local createElement_8 = React.createElement
        v2 = {
            Color = a1.stroke.Color,
            Thickness = a1.stroke.Thickness,
            Transparency = a1.stroke.Transparency,
            LineJoinMode = a1.stroke.LineJoinMode,
            BorderStrokePosition = a1.stroke.BorderStrokePosition,
        }
        v2[React.Tag] = (getTestIdTag(testId, "stroke"))
        v1 = createElement_8("UIStroke", v2)
    end

    v3.Stroke = v1

    return v3
end