-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.useSliderVariants
-- Decompile time: 3.42 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)
local SliderVariant = require(Foundation.Enums.SliderVariant)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
require(Foundation.Components.Types)

local Flags = require(Foundation.Utility.Flags)

local function variantsFactory(a1) -- Line: 44; upvalues: SliderVariant (val), InputSize (val)
    local v1 = {}
    v1[SliderVariant.Emphasis] = {
        bar = {tag = "bg-shift-200"},
        fill = {tag = "bg-emphasis"},
        knob = {
            hasShadow = true,
            style = a1.Color.Extended.White.White_100,
            dragStyle = a1.Color.System.Emphasis,
        },
    }
    v1[SliderVariant.Standard] = {
        bar = {tag = "bg-shift-200"},
        fill = {tag = "bg-system-contrast"},
        knob = {
            hasShadow = true,
            style = a1.Color.System.Contrast,
            dragStyle = a1.Color.System.Contrast,
            stroke = {
                Color = a1.Color.Stroke.Default.Color3,
                Transparency = a1.Color.Stroke.Default.Transparency,
                Thickness = a1.Stroke.Standard,
            },
        },
    }
    v1[SliderVariant.Utility] = {
        knob = {
            hasShadow = true,
            style = a1.Color.None,
            dragStyle = a1.Color.None,
            stroke = {
                Color = a1.Color.System.Contrast.Color3,
                Transparency = a1.Color.System.Contrast.Transparency,
                Thickness = a1.Stroke.Thicker,
            },
        },
    }
    local v2 = {}
    v2[InputSize.XSmall] = {bar = {height = a1.Size.Size_100}}
    v2[InputSize.Small] = {bar = {height = a1.Size.Size_150}}
    v2[InputSize.Medium] = {bar = {height = a1.Size.Size_200}}
    v2[InputSize.Large] = {bar = {height = a1.Size.Size_250}}
    local v3 = {}
    v3[true] = {
        selectionGroup = {
            SelectionBehaviorLeft = Enum.SelectionBehavior.Escape,
            SelectionBehaviorRight = Enum.SelectionBehavior.Escape,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        },
    }
    v3[false] = {
        selectionGroup = {
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
            SelectionBehaviorDown = Enum.SelectionBehavior.Escape,
        },
    }

    return {
        common = {
            bar = {tag = "position-center-center anchor-center-center radius-circle"},
            fill = {tag = "radius-circle"},
        },
        variants = v1,
        sizes = v2,
        orientation = v3,
    }
end

return function(a1, a2, a3, a4)
    -- Line: 138
    -- upvalues: VariantsContext (val), variantsFactory (val), Flags (val), composeStyleVariant (val)
    -- types: a4: boolean
    local v1 = VariantsContext.useVariants("Slider", variantsFactory, a1)

    if Flags.FoundationSliderCapture then
        return composeStyleVariant(v1.common, v1.variants[a3], v1.sizes[a2])
    end

    return composeStyleVariant(v1.common, v1.variants[a3], v1.sizes[a2], v1.orientation[a4])
end