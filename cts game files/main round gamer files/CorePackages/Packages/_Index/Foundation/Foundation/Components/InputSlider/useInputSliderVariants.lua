-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.useInputSliderVariants
-- Decompile time: 6.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local Flags = require(Foundation.Utility.Flags)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local getDisabledStyle = require(Foundation.Utility.getDisabledStyle)
local InputVariant = require(Foundation.Enums.InputVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 45; upvalues: getDisabledStyle (val), InputVariant (val)
    local v1 = {
        container = {tag = "col gap-small auto-y"},
        field = {
            tag = "size-full-600 radius-small",
            backgroundStyle = {
                Transparency = 0.001,
                Color3 = a1.Color.Extended.White.White_100.Color3,
            },
            cursor = {
                radius = UDim.new(0, a1.Radius.Small),
                offset = a1.Stroke.Thick,
                borderWidth = a1.Stroke.Thick,
            },
        },
        textBox = {tag = "text-body-small text-align-x-left text-align-y-center gui-object-defaults"},
        suffix = {tag = "auto-xy text-body-small"},
        fill = {
            filledStyle = a1.Color.Shift.Shift_300,
            unfilledStyle = a1.Color.Shift.Shift_200,
        },
    }
    local v2 = getDisabledStyle(a1.Color.Content.Default, true)
    local v3 = {
        textBox = {TextColor3 = v2.Color3, TextTransparency = v2.Transparency},
        suffix = {textStyle = getDisabledStyle(a1.Color.Content.Muted, true)},
        fill = {
            filledStyle = getDisabledStyle(v1.fill.filledStyle, true),
            unfilledStyle = getDisabledStyle(v1.fill.unfilledStyle, true),
        },
    }
    local v4 = {field = {tag = "stroke-standard stroke-position-inner stroke-system-emphasis"}}
    local v5 = {
        [InputVariant.Standard] = {
            [true] = v4,
            [false] = {field = {tag = "stroke-standard stroke-position-inner stroke-emphasis"}},
        },
        [InputVariant.Contrast] = {[true] = v4, [false] = {}},
        [InputVariant.Utility] = {[true] = {}, [false] = {}},
    }

    local function getTrackFill(a1, a2) -- Line: 109; upvalues: getDisabledStyle (upval)
        local v1 = {}
        v1[true] = {
            fill = {
                filledStyle = getDisabledStyle(a1, true),
                unfilledStyle = getDisabledStyle(a2, true),
            },
        }
        v1[false] = {fill = {filledStyle = a1, unfilledStyle = a2}}

        return v1
    end

    local v6 = {}
    v6[InputVariant.Standard] = (getTrackFill(a1.Color.Shift.Shift_300, a1.Color.Shift.Shift_100))
    v6[InputVariant.Contrast] = (getTrackFill(a1.Color.Shift.Shift_400, a1.Color.Shift.Shift_200))
    v6[InputVariant.Utility] = (getTrackFill(a1.Color.None, a1.Color.None))

    return {
        common = v1,
        stroke = {
            [true] = {field = {tag = "stroke-standard stroke-position-inner stroke-system-emphasis"}},
            [false] = {},
        },
        content = {
            [true] = {textBox = {tag = "content-emphasis"}, suffix = {tag = "content-default"}},
            [false] = {textBox = {tag = "content-default"}, suffix = {tag = "content-muted"}},
        },
        disabled = v3,
        outline = v5,
        trackFill = v6,
    }
end

return function(a1, a2, a3, a4, a5)
    -- Line: 141
    -- upvalues: VariantsContext (val), variantsFactory (val), Flags (val), InputVariant (val)
    -- upvalues: composeStyleVariant (val)
    -- types: a2: boolean, a3: boolean, a5: boolean
    local v1 = VariantsContext.useVariants("InputSlider", variantsFactory, a1)
    local disabled = if not a3 then v1.content[a2] else v1.disabled

    if Flags.FoundationInputSliderVariant then
        return composeStyleVariant(v1.common, v1.outline[a4][a2], disabled, v1.trackFill[if a4 ~= InputVariant.Utility then a4 else if not a5 then a4 else InputVariant.Standard][a3])
    end

    return composeStyleVariant(v1.common, v1.stroke[a2], disabled)
end