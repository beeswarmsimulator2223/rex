-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.SliderTrack
-- Decompile time: 2.63 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)
local SizeAnchor = require(script.Parent.SizeAnchor)
local View = require(Foundation.Components.View)
local calculateSliderValueFraction = require(script.Parent.calculateSliderValueFraction)

require(script.Parent.useSliderVariants)
require(script.Parent.useSliderThumbs)

return function(a1)
    -- Line: 31
    -- upvalues: React (val), View (val), calculateSliderValueFraction (val), Flags (val), SizeAnchor (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {tag = a1.bar.tag}
    local v2 = if not a1.isVertical then
        UDim2.new(1, 0, 0, a1.bar.height)
    else
        UDim2.new(0, a1.bar.height, 1, 0)
    v1.Size = v2
    v1.testId = ("%*--bar"):format(a1.testId)
    v2 = {}
    local createElement_2 = React.createElement
    local v3 = {tag = a1.fill.tag}
    v3.AnchorPoint = if a1.isRange then
        nil
    else
        if not a1.isVertical then nil else Vector2.new(0, 1)
    v3.Position = if not a1.isRange then
        if not a1.isVertical then nil else UDim2.fromScale(0, 1)
    else
        a1.thumbSpan:map(function(a1) -- Line: 41
            return a1.Position
        end)
    local v4 = if not a1.isRange then
        a1.singleValue:map(function(a1_2)
            -- Line: 50
            -- upvalues: calculateSliderValueFraction (upval), a1 (val)
            -- types: a1_2: number
            local v1 = calculateSliderValueFraction(a1_2, a1.range)

            if a1.isVertical then
                return (UDim2.fromScale(1, v1))
            end

            return (UDim2.fromScale(v1, 1))
        end)
    else
        a1.thumbSpan:map(function(a1) -- Line: 47
            return a1.Size
        end)
    v3.Size = v4
    v3.testId = ("%*--fill"):format(a1.testId)
    v2.Fill = createElement_2(
        View,
        v3,
        {
            SizeAnchor = if not Flags.FoundationSliderAutoSizeFix then nil else React.createElement(SizeAnchor),
        }
    )

    return createElement(View, v1, v2)
end