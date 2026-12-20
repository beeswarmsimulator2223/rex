-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Knob.useKnobVariants
-- Decompile time: 2.74 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Components.Types)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local getKnobSize = require(script.Parent.getKnobSize)
local IconSize = require(Foundation.Enums.IconSize)

local function computeProps(a1) -- Line: 33; types: a1: table
    return {knob = {size = a1.size, iconSize = a1.iconSize}}
end

local function variantsFactory(a1) -- Line: 45; upvalues: InputSize (val), IconSize (val), getKnobSize (val)
    local v1 = {}
    local XSmall = InputSize.XSmall
    local v2 = {iconSize = IconSize.XSmall, size = getKnobSize(a1, InputSize.XSmall)}
    v1[XSmall] = {knob = {size = v2.size, iconSize = v2.iconSize}}
    local Small = InputSize.Small
    v2 = {iconSize = IconSize.Small, size = getKnobSize(a1, InputSize.Small)}
    v1[Small] = {knob = {size = v2.size, iconSize = v2.iconSize}}
    local Medium = InputSize.Medium
    v2 = {iconSize = IconSize.Small, size = getKnobSize(a1, InputSize.Medium)}
    v1[Medium] = {knob = {size = v2.size, iconSize = v2.iconSize}}
    local Large = InputSize.Large
    v2 = {iconSize = IconSize.Small, size = getKnobSize(a1, InputSize.Large)}
    v1[Large] = {knob = {size = v2.size, iconSize = v2.iconSize}}
    local v3 = {}
    v3[false] = {
        knob = {style = a1.Color.Content.Emphasis},
        iconContainer = {backgroundStyle = a1.Inverse.Content.Emphasis},
    }
    v3[true] = {
        knob = {style = a1.Inverse.Content.Emphasis},
        iconContainer = {backgroundStyle = a1.Color.Content.Emphasis},
    }

    return {
        common = {
            knob = {
                tag = "align-x-center align-y-center position-center-center anchor-center-center auto-xy radius-circle",
            },
        },
        sizes = v1,
        isInverse = v3,
    }
end

return function(a1, a2, a3)
    -- Line: 93
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a3: boolean
    local v1 = VariantsContext.useVariants("Knob", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.isInverse[a3])
end