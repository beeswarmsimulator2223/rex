-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.FeedbackAlert.useFeedbackAlertVariants
-- Decompile time: 1.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local AlertSeverity = require(Foundation.Enums.AlertSeverity)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function createSeverityStyles(a1, a2) -- Line: 34
    return {
        icon = {style = a2},
        stroke = {Thickness = 1, Color = a2.Color3, Transparency = a2.Transparency},
        backgroundStyle = {Transparency = 0.95, Color3 = a2.Color3},
    }
end

local function variantsFactory(a1) -- Line: 49; upvalues: AlertSeverity (val), createSeverityStyles (val)
    local v1 = {}
    v1[AlertSeverity.Info] = (createSeverityStyles(a1, a1.Color.System.Emphasis))
    v1[AlertSeverity.Warning] = (createSeverityStyles(a1, a1.Color.System.Warning))
    v1[AlertSeverity.Success] = (createSeverityStyles(a1, a1.Color.System.Success))
    v1[AlertSeverity.Error] = (createSeverityStyles(a1, a1.Color.System.Alert))

    return {
        common = {
            container = {
                tag = "col align-x-left align-y-center gap-medium size-full-0 auto-y padding-large radius-medium",
            },
            headerRow = {tag = "row align-y-center gap-medium size-full-0 auto-y"},
            title = {tag = "shrink auto-xy text-title-medium text-truncate-split content-emphasis"},
            subtitle = {tag = "shrink auto-xy text-body-medium text-truncate-split content-default"},
            description = {
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left text-truncate-split content-default",
            },
            link = {tag = "shrink auto-xy text-body-medium text-truncate-split content-emphasis"},
        },
        severity = v1,
    }
end

return function(a1, a2) -- Line: 81; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("FeedbackAlert", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.severity[a2])
end