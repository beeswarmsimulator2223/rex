-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Accordion.useAccordionItemVariants
-- Decompile time: 2.35 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local IconSize = require(Foundation.Enums.IconSize)

local function u35(a1) -- Line: 30; upvalues: StateLayerAffordance (val), InputSize (val), IconSize (val)
    local v1 = {
        container = {
            tag = "col flex-y-between align-x-center size-full-0 auto-y",
            stateLayer = {affordance = StateLayerAffordance.None},
        },
        header = {tag = "row flex-x-between align-y-center"},
        content = {tag = "size-full-0 auto-y padding-top-xsmall"},
        icon = {style = a1.Color.Content.Emphasis},
        text = {tag = "auto-y text-align-x-left text-truncate-end content-emphasis"},
        textContainer = {tag = "col grow auto-y"},
        description = {tag = "size-full-0 auto-y text-align-x-left text-truncate-end"},
    }
    local v2 = {}
    v2[InputSize.XSmall] = {
        container = {tag = "radius-small"},
        header = {tag = "gap-small size-full-600"},
        content = {tag = "padding-bottom-small"},
        icon = {size = IconSize.XSmall},
        text = {tag = "text-title-small"},
        description = {tag = "text-body-small"},
    }
    v2[InputSize.Small] = {
        container = {tag = "radius-medium"},
        header = {tag = "gap-small size-full-800"},
        content = {tag = "padding-bottom-large"},
        icon = {size = IconSize.Small},
        text = {tag = "text-title-small"},
        description = {tag = "text-body-small"},
    }
    v2[InputSize.Medium] = {
        container = {tag = "radius-medium"},
        header = {tag = "gap-small size-full-1000"},
        content = {tag = "padding-bottom-xlarge"},
        icon = {size = IconSize.Medium},
        text = {tag = "text-title-medium"},
        description = {tag = "text-body-medium"},
    }
    v2[InputSize.Large] = {
        container = {tag = "radius-medium"},
        header = {tag = "gap-small size-full-1200"},
        content = {tag = "padding-bottom-xlarge"},
        icon = {size = IconSize.Large},
        text = {tag = "text-title-large"},
        description = {tag = "text-body-medium"},
    }

    return {
        common = v1,
        sizes = v2,
        isContained = {[true] = {header = {tag = "padding-x-medium"}, content = {tag = "padding-x-medium"}}},
    }
end

return function(a1, a2, a3)
    -- Line: 89
    -- upvalues: VariantsContext (val), u35 (val), composeStyleVariant (val)
    -- types: a3: boolean
    local v1 = VariantsContext.useVariants("AccordionItem", u35, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.isContained[a3])
end