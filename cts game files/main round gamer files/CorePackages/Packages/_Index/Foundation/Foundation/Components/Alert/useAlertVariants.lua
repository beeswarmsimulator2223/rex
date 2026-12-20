-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Alert.useAlertVariants
-- Decompile time: 3.70 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local AlertSeverity = require(Foundation.Enums.AlertSeverity)
local AlertVariant = require(Foundation.Enums.AlertVariant)
local ColorMode = require(Foundation.Enums.ColorMode)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function createSeverityVariant(a1, a2, a3, a4) -- Line: 40; types: a2: number
    return {
        container = {backgroundStyle = {Color3 = a1.Color3, Transparency = a2}},
        icon = {style = a3},
        border = {backgroundStyle = a4},
    }
end

local function variantsFactory(a1)
    -- Line: 58
    -- upvalues: AlertSeverity (val), createSeverityVariant (val), AlertVariant (val)
    local v1 = {top = UDim.new(0, a1.Size.Size_150 + 1)}
    local v2 = {
        top = UDim.new(0, a1.Size.Size_150),
        bottom = UDim.new(0, a1.Size.Size_150),
    }
    local Size_500 = a1.Size.Size_500
    local v3 = {tag = "text-body-medium text-wrap text-align-x-left content-emphasis", padding = v1}
    local v4 = {
        main = {tag = "row align-y-top gap-medium size-full-0 auto-y padding-x-large padding-y-medium"},
        stack = {tag = "col fill gap-small auto-y"},
        iconFrame = {Size = UDim2.fromOffset(Size_500, Size_500)},
        message = v3,
        link = v3,
        border = {Size = UDim2.new(1, 0, 0, a1.Stroke.Standard)},
    }
    local v5 = {}
    v5[AlertSeverity.Info] = (createSeverityVariant(a1.Color.System.Neutral, 0.9, a1.Color.System.Emphasis, a1.Color.Stroke.Emphasis))
    v5[AlertSeverity.Success] = (createSeverityVariant(a1.Color.System.Success, 0.9, a1.Color.System.Success, a1.Color.Stroke.Emphasis))
    v5[AlertSeverity.Warning] = (createSeverityVariant(a1.Color.System.Warning, 0.84, a1.Color.System.Warning, a1.Color.System.Warning))
    v5[AlertSeverity.Error] = (createSeverityVariant(a1.Color.System.Alert, 0.84, a1.Color.System.Alert, a1.Color.System.Alert))
    local v6 = {
        [AlertVariant.Feedback] = {
            container = {
                tag = "radius-medium row align-y-top gap-medium size-full-0 auto-y padding-x-large padding-y-medium",
            },
        },
        [AlertVariant.System] = {container = {tag = "col size-full-0 auto-y"}},
    }
    local v7 = {container = {tag = "stroke-standard stroke-emphasis"}}
    local v8 = {
        [AlertSeverity.Info] = v7,
        [AlertSeverity.Success] = v7,
        [AlertSeverity.Warning] = {container = {tag = "stroke-standard stroke-system-warning"}},
        [AlertSeverity.Error] = {container = {tag = "stroke-standard stroke-system-alert"}},
    }
    local v9 = Size_500 - a1.Size.Size_100
    local v10 = {
        tag = "radius-circle",
        Size = UDim2.fromOffset(v9, v9),
        Position = UDim2.fromOffset((Size_500 - v9) / 2, (Size_500 - v9) / 2),
        backgroundStyle = a1.Color.Extended.White.White_100,
    }

    return {
        common = v4,
        severity = v5,
        variants = v6,
        strokes = v8,
        backplates = {
            [AlertSeverity.Info] = {iconBackplate = v10},
            [AlertSeverity.Success] = {iconBackplate = v10},
            [AlertSeverity.Warning] = {},
            [AlertSeverity.Error] = {iconBackplate = v10},
        },
        isStacked = {
            [false] = {
                message = {tag = "fill auto-y"},
                link = {tag = "auto-xy"},
                linkContainer = {tag = "auto-xy"},
            },
            [true] = {
                message = {tag = "size-full-0 auto-y"},
                link = {tag = "size-full-0 auto-y", padding = v2},
                linkContainer = {tag = "size-full-0 auto-y"},
            },
        },
    }
end

return function(a1, a2, a3, a4)
    -- Line: 178
    -- upvalues: VariantsContext (val), variantsFactory (val), ColorMode (val), composeStyleVariant (val)
    -- upvalues: AlertVariant (val)
    -- types: a4: boolean
    local v1 = VariantsContext.useVariants("Alert", variantsFactory, a1)
    return composeStyleVariant(
        v1.common,
        v1.severity[a2],
        v1.variants[a3],
        v1.isStacked[a4],
        if a3 ~= AlertVariant.Feedback then {} else v1.strokes[a2],
        if not (a1.Config.ColorMode.Name == ColorMode.Dark) then
            {}
        else
            v1.backplates[a2]
    )
end