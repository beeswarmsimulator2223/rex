-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.SegmentedControl.useSegmentedControlVariants
-- Decompile time: 8.97 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local FillBehavior = require(Foundation.Enums.FillBehavior)
local InputSize = require(Foundation.Enums.InputSize)
local IconSize = require(Foundation.Enums.IconSize)
local SegmentedControlVariant = require(Foundation.Enums.SegmentedControlVariant)
local Flags = require(Foundation.Utility.Flags)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function strokeFromStyle(a1, a2) -- Line: 39; types: a2: number
    return {
        Color = a1.Color3,
        Transparency = a1.Transparency,
        Thickness = a2,
        BorderStrokePosition = Enum.BorderStrokePosition.Outer,
    }
end

local function variantsFactory_DEPRECATED(a1) -- Line: 48; upvalues: InputSize (val), IconSize (val)
    local v1 = {
        container = {tag = "row align-y-center auto-x bg-surface-300"},
        segment = {tag = "row align-y-center size-0-full auto-x"},
        text = {tag = "auto-x text-truncate-end content-emphasis"},
        icon = {style = a1.Color.Content.Emphasis},
        divider = {tag = "row"},
    }
    local v2 = {}
    v2[InputSize.XSmall] = {
        container = {tag = "size-600"},
        segment = {tag = "padding-small"},
        text = {tag = "text-caption-small"},
        icon = {size = IconSize.Small},
        divider = {Size = UDim2.new(0, a1.Stroke.Standard, 1, 0)},
    }
    v2[InputSize.Small] = {
        container = {tag = "size-800"},
        segment = {tag = "padding-small"},
        text = {tag = "text-caption-small"},
        icon = {size = IconSize.Medium},
        divider = {Size = UDim2.new(0, a1.Stroke.Standard, 1, 0)},
    }
    v2[InputSize.Medium] = {
        container = {tag = "size-1000 padding-xsmall"},
        segment = {tag = "padding-small"},
        text = {tag = "text-caption-medium"},
        icon = {size = IconSize.Medium},
        divider = {Size = UDim2.new(0, a1.Stroke.Standard, 1, 0)},
    }
    v2[InputSize.Large] = {
        container = {tag = "size-1200 padding-xsmall"},
        segment = {tag = "padding-medium"},
        text = {tag = "text-caption-medium"},
        icon = {size = IconSize.Large},
        divider = {Size = UDim2.new(0, a1.Stroke.Standard, 1, 0)},
    }

    return {
        common = v1,
        sizes = v2,
        defaultRadius = {
            [InputSize.XSmall] = {container = {tag = "radius-medium"}, segment = {tag = "radius-medium"}},
            [InputSize.Small] = {container = {tag = "radius-medium"}, segment = {tag = "radius-medium"}},
            [InputSize.Medium] = {container = {tag = "radius-medium"}, segment = {tag = "radius-small"}},
            [InputSize.Large] = {container = {tag = "radius-medium"}, segment = {tag = "radius-small"}},
        },
        circularRadius = {container = {tag = "radius-circle"}, segment = {tag = "radius-circle"}},
    }
end

local function variantsFactory(a1)
    -- Line: 124
    -- upvalues: SegmentedControlVariant (val), InputSize (val), IconSize (val), FillBehavior (val)
    local v1 = {[SegmentedControlVariant.Filled] = {container = {tag = "bg-shift-200"}}}
    local Stroke = SegmentedControlVariant.Stroke
    local v2 = {}
    local v3 = {}
    local Emphasis = a1.Color.Stroke.Emphasis
    v3.stroke = {
        Color = Emphasis.Color3,
        Transparency = Emphasis.Transparency,
        Thickness = a1.Stroke.Standard,
        BorderStrokePosition = Enum.BorderStrokePosition.Outer,
    }
    v2.container = v3
    v1[Stroke] = v2
    v1[SegmentedControlVariant.Utility] = {}
    local v4 = {}
    v4[InputSize.XSmall] = {
        segment = {tag = "padding-x-small"},
        text = {tag = "text-label-small"},
        icon = {size = IconSize.XSmall},
    }
    v4[InputSize.Small] = {
        segment = {tag = "padding-x-medium"},
        text = {tag = "text-label-small"},
        icon = {size = IconSize.Small},
    }
    v4[InputSize.Medium] = {
        container = {tag = "padding-xsmall"},
        segment = {tag = "padding-x-medium"},
        text = {tag = "text-label-medium"},
        icon = {size = IconSize.Medium},
    }
    v4[InputSize.Large] = {
        container = {tag = "padding-xsmall"},
        segment = {tag = "padding-x-large"},
        text = {tag = "text-label-large"},
        icon = {size = IconSize.Large},
    }
    v2 = {
        [InputSize.XSmall] = {container = {tag = "size-0-600 auto-x"}},
        [InputSize.Small] = {container = {tag = "size-0-800 auto-x"}},
        [InputSize.Medium] = {container = {tag = "size-0-1000 auto-x"}},
        [InputSize.Large] = {container = {tag = "size-0-1200 auto-x"}},
    }
    v3 = {
        [FillBehavior.Fit] = {segment = {tag = "size-0-full auto-xy"}},
        [FillBehavior.Fill] = {segment = {tag = "grow auto-xy"}},
    }
    local v5 = {
        [InputSize.XSmall] = {container = {tag = "size-full-600"}},
        [InputSize.Small] = {container = {tag = "size-full-800"}},
        [InputSize.Medium] = {container = {tag = "size-full-1000"}},
        [InputSize.Large] = {container = {tag = "size-full-1200"}},
    }
    local v6 = {
        [InputSize.XSmall] = {},
        [InputSize.Small] = {segment = {tag = "padding-x-medium"}},
        [InputSize.Medium] = {segment = {tag = "padding-x-large"}},
        [InputSize.Large] = {segment = {tag = "padding-x-xlarge"}},
    }
    local v7 = {}
    v7[true] = {
        text = {style = a1.Color.Content.Emphasis},
        icon = {style = a1.Color.Content.Emphasis},
    }
    v7[false] = {
        text = {style = a1.Color.Content.Default},
        icon = {style = a1.Color.Content.Default},
    }

    return {
        common = {
            container = {tag = "row flex-y-fill align-y-center gap-xxsmall"},
            segment = {tag = "row align-x-center align-y-center"},
            text = {tag = "auto-x text-align-x-center text-truncate-end"},
            icon = {},
        },
        activeStyles = v7,
        variantStyles = v1,
        sizes = v4,
        fitSizes = v2,
        fillBehaviorStyles = v3,
        fillSizes = v5,
        utilityPadding = v6,
        defaultRadius = {
            [InputSize.XSmall] = {container = {tag = "radius-medium"}, segment = {tag = "radius-medium"}},
            [InputSize.Small] = {container = {tag = "radius-medium"}, segment = {tag = "radius-medium"}},
            [InputSize.Medium] = {container = {tag = "radius-medium"}, segment = {tag = "radius-small"}},
            [InputSize.Large] = {container = {tag = "radius-medium"}, segment = {tag = "radius-small"}},
        },
        circularRadius = {container = {tag = "radius-circle"}, segment = {tag = "radius-circle"}},
    }
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 244
    -- upvalues: Flags (val), VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- upvalues: SegmentedControlVariant (val), FillBehavior (val), variantsFactory_DEPRECATED (val)
    -- types: a5: boolean?, a6: boolean?
    local v1

    if Flags.FoundationSegmentedControlBeta then
        v1 = VariantsContext.useVariants("SegmentedControl", variantsFactory, a1)
        return composeStyleVariant(
            v1.common,
            v1.sizes[a2],
            if a3 ~= SegmentedControlVariant.Utility then {} else v1.utilityPadding[a2],
            if a4 ~= FillBehavior.Fill then v1.fitSizes[a2] else v1.fillSizes[a2],
            v1.fillBehaviorStyles[a4],
            v1.activeStyles[a6 == true],
            v1.variantStyles[a3],
            if not a5 then v1.defaultRadius[a2] else v1.circularRadius
        )
    end

    v1 = VariantsContext.useVariants("SegmentedControl", variantsFactory_DEPRECATED, a1)

    return composeStyleVariant(v1.common, v1.sizes[a2], if not a5 then v1.defaultRadius[a2] else v1.circularRadius)
end