-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Toggle.useToggleVariants
-- Decompile time: 3.31 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.InternalInput)

local InputSize = require(Foundation.Enums.InputSize)
require(Foundation.Enums.ControlState)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local getKnobSize = require(Foundation.Components.Knob.getKnobSize)

local function computeProps(a1) -- Line: 29; types: a1: table
    local Offset = a1.knobSize.X.Offset
    local v1 = (a1.size.height - Offset) / 2

    return {
        input = {
            tag = a1.tag,
            size = UDim2.fromOffset(a1.size.width, a1.size.height),
            stroke = {thickness = a1.strokeThickness},
        },
        knob = {
            offPosition = UDim2.new(0, v1, 0.5, 0),
            onPosition = UDim2.new(0, a1.size.width - Offset - v1, 0.5, 0),
        },
    }
end

local function variantsFactory(a1) -- Line: 53; upvalues: InputSize (val), computeProps (val), getKnobSize (val)
    local v1 = {
        input = {
            colors = {
                backgroundStyle = a1.Color.ActionStandard.Background,
                hoverStyle = a1.Color.State.Hover,
                checkedStyle = a1.Color.System.Contrast,
                labelStyle = a1.Color.Content.Emphasis,
                labelHoverStyle = a1.Color.Content.Emphasis,
            },
            cursorRadius = UDim.new(0, a1.Radius.Circle),
        },
    }
    local v2 = {}
    v2[InputSize.XSmall] = (computeProps({
        tag = "radius-circle",
        size = {width = a1.Size.Size_700, height = a1.Size.Size_400},
        knobSize = getKnobSize(a1, InputSize.XSmall),
        strokeThickness = a1.Stroke.None,
    }))
    v2[InputSize.Small] = (computeProps({
        tag = "radius-circle",
        size = {width = a1.Size.Size_800, height = a1.Size.Size_500},
        knobSize = getKnobSize(a1, InputSize.Small),
        strokeThickness = a1.Stroke.None,
    }))
    v2[InputSize.Medium] = (computeProps({
        tag = "radius-circle",
        size = {width = a1.Size.Size_1000, height = a1.Size.Size_600},
        knobSize = getKnobSize(a1, InputSize.Medium),
        strokeThickness = a1.Stroke.None,
    }))
    v2[InputSize.Large] = (computeProps({
        tag = "radius-circle",
        size = {width = a1.Size.Size_1100, height = a1.Size.Size_600},
        knobSize = getKnobSize(a1, InputSize.Medium),
        strokeThickness = a1.Stroke.None,
    }))

    return {common = v1, sizes = v2}
end

return function(a1, a2) -- Line: 96; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Toggle", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2])
end