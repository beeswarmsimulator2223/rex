-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.StatusIndicator.useStatusIndicatorVariants
-- Decompile time: 6.27 ms

local Foundation = script:FindFirstAncestor("Foundation")
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
local StatusIndicatorShape = require(Foundation.Enums.StatusIndicatorShape)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local indexBindable = require(Foundation.Utility.indexBindable)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local devAssert = require(Foundation.Utility.devAssert)
local Constants = require(Foundation.Constants)
local getStatusIndicatorMaskWidth = require(script.Parent.getStatusIndicatorMaskWidth)
local getStatusIndicatorSize = require(script.Parent.getStatusIndicatorSize)
local u60 = Font.new(Constants.BUILDER_SANS_FONT_ASSET, Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)

function variantsFactory(a1)
    -- Line: 38
    -- upvalues: u60 (val), getStatusIndicatorMaskWidth (val), StatusIndicatorVariant (val), StatusIndicatorShape (val)
    -- upvalues: getStatusIndicatorSize (val), StatusIndicatorSize (val)
    local v1 = {
        content = {
            tag = "auto-xy text-align-x-left",
            font = u60,
            typography = a1.Typography.LabelSmall,
        },
        stroke = {Thickness = getStatusIndicatorMaskWidth(a1)},
    }
    local v2 = {}
    v2[StatusIndicatorVariant.Alert] = {
        container = {tag = "bg-system-alert"},
        content = {style = a1.DarkMode.Content.Emphasis},
    }
    v2[StatusIndicatorVariant.Success] = {
        container = {tag = "bg-system-success"},
        content = {style = a1.LightMode.Content.Emphasis},
    }
    v2[StatusIndicatorVariant.Warning] = {
        container = {tag = "bg-system-warning"},
        content = {style = a1.LightMode.Content.Emphasis},
    }
    v2[StatusIndicatorVariant.Emphasis] = {
        container = {tag = "bg-system-emphasis"},
        content = {style = a1.DarkMode.Content.Emphasis},
    }
    v2[StatusIndicatorVariant.Neutral] = {
        container = {tag = "bg-system-neutral"},
        content = {style = a1.Inverse.Content.Emphasis},
    }
    v2[StatusIndicatorVariant.Standard] = {
        container = {tag = "bg-action-standard"},
        content = {style = a1.Color.Content.Emphasis},
    }
    v2[StatusIndicatorVariant.Contrast_Experiment] = {
        container = {tag = "bg-system-contrast"},
        content = {style = a1.Inverse.Content.Emphasis},
    }
    v2[StatusIndicatorVariant.Voice] = {container = {backgroundStyle = a1.Color.Extended.Orange.Orange_600}}
    local v3 = {}
    v3[StatusIndicatorShape.Circle] = {container = {tag = "radius-circle"}, stroke = {LineJoinMode = Enum.LineJoinMode.Round}}
    v3[StatusIndicatorShape.Ring] = {
        container = {tag = "align-x-center align-y-center radius-circle"},
        ring = {tag = "radius-circle bg-surface-100"},
        stroke = {LineJoinMode = Enum.LineJoinMode.Round},
    }
    v3[StatusIndicatorShape.Square] = {container = {tag = "radius-none"}, stroke = {LineJoinMode = Enum.LineJoinMode.Miter}}

    local function squareSize(a1_2, a2, a3)
        -- Line: 140
        -- upvalues: getStatusIndicatorSize (upval), a1 (val)
        -- types: a2: boolean, a3: number?
        local v1 = (getStatusIndicatorSize(a1, a1_2, a2)) * (a3 or 1)
        return UDim2.fromOffset(v1, v1)
    end

    local v4 = {}
    local XXSmall = StatusIndicatorSize.XXSmall
    local v5 = {}
    local v6 = {}
    local XXSmall_2 = StatusIndicatorSize.XXSmall
    local v7 = getStatusIndicatorSize(a1, XXSmall_2, false) * 1
    v6.size = UDim2.fromOffset(v7, v7)
    v5.container = v6
    v6 = {}
    local XXSmall_3 = StatusIndicatorSize.XXSmall
    v7 = getStatusIndicatorSize(a1, XXSmall_3, false) * 0.5
    v6.size = UDim2.fromOffset(v7, v7)
    v5.ring = v6
    v4[XXSmall] = v5
    local XSmall = StatusIndicatorSize.XSmall
    v5 = {}
    v6 = {}
    local XSmall_2 = StatusIndicatorSize.XSmall
    v7 = getStatusIndicatorSize(a1, XSmall_2, false) * 1
    v6.size = UDim2.fromOffset(v7, v7)
    v5.container = v6
    v6 = {}
    local XSmall_3 = StatusIndicatorSize.XSmall
    v7 = getStatusIndicatorSize(a1, XSmall_3, false) * 0.5
    v6.size = UDim2.fromOffset(v7, v7)
    v5.ring = v6
    v4[XSmall] = v5
    local Small = StatusIndicatorSize.Small
    v5 = {}
    v6 = {}
    local Small_2 = StatusIndicatorSize.Small
    v7 = getStatusIndicatorSize(a1, Small_2, false) * 1
    v6.size = UDim2.fromOffset(v7, v7)
    v5.container = v6
    v6 = {}
    local Small_3 = StatusIndicatorSize.Small
    v7 = getStatusIndicatorSize(a1, Small_3, false) * 0.5
    v6.size = UDim2.fromOffset(v7, v7)
    v5.ring = v6
    v4[Small] = v5
    local Medium = StatusIndicatorSize.Medium
    v5 = {}
    v6 = {}
    local Medium_2 = StatusIndicatorSize.Medium
    v7 = getStatusIndicatorSize(a1, Medium_2, false) * 1
    v6.size = UDim2.fromOffset(v7, v7)
    v5.container = v6
    v6 = {}
    local Medium_3 = StatusIndicatorSize.Medium
    v7 = getStatusIndicatorSize(a1, Medium_3, false) * 0.5
    v6.size = UDim2.fromOffset(v7, v7)
    v5.ring = v6
    v4[Medium] = v5
    local Large = StatusIndicatorSize.Large
    v5 = {}
    v6 = {}
    local Large_2 = StatusIndicatorSize.Large
    v7 = getStatusIndicatorSize(a1, Large_2, false) * 1
    v6.size = UDim2.fromOffset(v7, v7)
    v5.container = v6
    v6 = {}
    local Large_3 = StatusIndicatorSize.Large
    v7 = getStatusIndicatorSize(a1, Large_3, false) * 0.5
    v6.size = UDim2.fromOffset(v7, v7)
    v5.ring = v6
    v4[Large] = v5
    local Pictogram = StatusIndicatorSize.Pictogram
    v5 = {}
    v6 = {}
    local Pictogram_2 = StatusIndicatorSize.Pictogram
    v7 = getStatusIndicatorSize(a1, Pictogram_2, false) * 1
    v6.size = UDim2.fromOffset(v7, v7)
    v5.container = v6
    v6 = {}
    local Pictogram_3 = StatusIndicatorSize.Pictogram
    v7 = getStatusIndicatorSize(a1, Pictogram_3, false) * 0.5
    v6.size = UDim2.fromOffset(v7, v7)
    v5.ring = v6
    v4[Pictogram] = v5
    local v8 = {}
    v5 = {}
    local Small_4 = StatusIndicatorSize.Small
    local v9 = getStatusIndicatorSize(a1, Small_4, true) * 1
    v5.size = UDim2.fromOffset(v9, v9)
    v8.container = v5
    v5 = {}
    v6 = {}
    local Large_4 = StatusIndicatorSize.Large
    v7 = getStatusIndicatorSize(a1, Large_4, true) * 1
    v6.size = UDim2.fromOffset(v7, v7)
    v5.container = v6
    v5.content = {typography = a1.Typography.LabelMedium}

    return {
        common = v1,
        variants = v2,
        hasValue = {[true] = {container = {tag = "row align-x-center align-y-center auto-x padding-xsmall"}}},
        shape = v3,
        sizes = v4,
        numericSizes = {
            [StatusIndicatorSize.XXSmall] = v8,
            [StatusIndicatorSize.XSmall] = v8,
            [StatusIndicatorSize.Small] = v8,
            [StatusIndicatorSize.Medium] = v8,
            [StatusIndicatorSize.Large] = v5,
            [StatusIndicatorSize.Pictogram] = v5,
        },
    }
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 199
    -- upvalues: devAssert (val), StatusIndicatorVariant (val), indexBindable (val), VariantsContext (val)
    -- upvalues: composeStyleVariant (val)
    -- types: a3: boolean
    devAssert(a2 ~= StatusIndicatorVariant.Contrast_Experiment, "Contrast is not a supported StatusIndicator variant.")

    local v1 = false

    if a2 == StatusIndicatorVariant.Alert then
        v1 = a3
    end

    devAssert(not v1, "Alert is not a supported numeric StatusIndicator variant.")

    local v2 = if not a6 then
        nil
    else
        {
            stroke = {
                Color = indexBindable(a6, "Color3"),
                Transparency = indexBindable(a6, "Transparency"),
            },
        }
    local v3 = VariantsContext.useVariants("StatusIndicator", variantsFactory, a1)

    return composeStyleVariant(v3.common, v3.variants[a2], v3.hasValue[a3], v3.shape[a4], if not a3 then v3.sizes[a5] else v3.numericSizes[a5], v2)
end