-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.SystemBanner.useSystemBannerVariants
-- Decompile time: 2.56 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local AlertVariant = require(Foundation.Enums.AlertVariant)
local AlertSeverity = require(Foundation.Enums.AlertSeverity)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function createStandardVariantStyles(a1, a2) -- Line: 31; upvalues: ColorNamespace (val)
    return {
        container = {tag = "bg-shift-200", colorNamespace = ColorNamespace.Color},
        title = {style = a1.Color.Content.Emphasis},
        description = {style = a1.Color.Content.Default},
        icon = {style = a2},
    }
end

local function createEmphasisVariantStyles(a1, a2, a3) -- Line: 43; types: a2: string
    return {
        container = {tag = a2, colorNamespace = a3},
        title = {style = a1[a3].Content.Emphasis},
        description = {style = a1[a3].Content.Default},
        icon = {style = a1[a3].Content.Emphasis},
    }
end

local function variantsFactory(a1)
    -- Line: 59
    -- upvalues: AlertVariant (val), AlertSeverity (val), createStandardVariantStyles (val)
    -- upvalues: createEmphasisVariantStyles (val), ColorNamespace (val)
    local v1 = {}
    local Standard = AlertVariant.Standard
    local v2 = {}
    v2[AlertSeverity.Info] = (createStandardVariantStyles(a1, a1.Color.System.Emphasis))
    v2[AlertSeverity.Warning] = (createStandardVariantStyles(a1, a1.Color.System.Warning))
    v2[AlertSeverity.Success] = (createStandardVariantStyles(a1, a1.Color.System.Success))
    v2[AlertSeverity.Error] = (createStandardVariantStyles(a1, a1.Color.System.Alert))
    v1[Standard] = v2
    local Emphasis = AlertVariant.Emphasis
    v2 = {}
    v2[AlertSeverity.Info] = (createEmphasisVariantStyles(a1, "bg-system-emphasis", ColorNamespace.DarkMode))
    v2[AlertSeverity.Warning] = (createEmphasisVariantStyles(a1, "bg-system-warning", ColorNamespace.LightMode))
    v2[AlertSeverity.Success] = (createEmphasisVariantStyles(a1, "bg-system-success", ColorNamespace.LightMode))
    v2[AlertSeverity.Error] = (createEmphasisVariantStyles(a1, "bg-system-alert", ColorNamespace.DarkMode))
    v1[Emphasis] = v2

    return {
        common = {
            container = {tag = "row gap-medium size-full-0 auto-y padding-x-medium padding-y-large"},
            title = {tag = "auto-xy padding-y-xxsmall text-title-medium text-wrap text-align-x-left"},
            description = {tag = "auto-xy text-body-medium text-wrap text-align-x-left"},
        },
        severity = v1,
    }
end

return function(a1, a2, a3)
    -- Line: 98
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("SystemBanner", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.severity[a2][a3])
end