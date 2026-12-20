-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.StatusBadge.useStatusBadgeVariants
-- Decompile time: 1.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local StatusBadgeShape = require(Foundation.Enums.StatusBadgeShape)
local StatusBadgeSize = require(Foundation.Enums.StatusBadgeSize)
local StatusBadgeVariant = require(Foundation.Enums.StatusBadgeVariant)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

function variantsFactory(a1)
    -- Line: 41
    -- upvalues: StatusBadgeVariant (val), StatusBadgeShape (val), StatusBadgeSize (val)
    local v1 = {
        container = {tag = "row align-x-center align-y-center auto-xy"},
        statusLight = {tag = "row align-x-center align-y-center auto-x size-0-300 padding-x-xxsmall"},
        content = {tag = "row align-y-center auto-x size-0-full"},
        dot = {tag = "radius-circle"},
        text = {
            tag = "auto-xy text-align-x-left text-truncate-split padding-right-xxsmall",
            style = a1.Color.Content.Emphasis,
        },
    }
    local v2 = {
        [StatusBadgeVariant.Standard] = {dot = {tag = "bg-system-neutral"}},
        [StatusBadgeVariant.Emphasis] = {dot = {tag = "bg-system-emphasis"}},
        [StatusBadgeVariant.Success] = {dot = {tag = "bg-system-success"}},
        [StatusBadgeVariant.Warning] = {dot = {tag = "bg-system-warning"}},
        [StatusBadgeVariant.Alert] = {dot = {tag = "bg-system-alert"}},
    }
    local v3 = {
        [StatusBadgeShape.Utility] = {},
        [StatusBadgeShape.Box] = {container = {tag = "radius-small bg-shift-200"}},
    }
    local v4 = {
        [StatusBadgeSize.XSmall] = {
            container = {tag = "size-0-400"},
            content = {tag = "gap-xxsmall"},
            dot = {tag = "size-150"},
            text = {tag = "text-caption-small"},
        },
    }
    v4[StatusBadgeSize.Small] = {
        container = {tag = "size-0-600"},
        content = {gap = a1.Size.Size_150},
        dot = {tag = "size-200"},
        text = {tag = "text-caption-medium"},
    }

    return {
        common = v1,
        variants = v2,
        shapes = v3,
        sizes = v4,
        boxSizes = {
            [StatusBadgeSize.XSmall] = {container = {tag = "padding-x-xsmall"}},
            [StatusBadgeSize.Small] = {container = {tag = "padding-x-small"}},
        },
    }
end

return function(a1, a2, a3, a4)
    -- Line: 116
    -- upvalues: VariantsContext (val), composeStyleVariant (val), StatusBadgeShape (val)
    local v1 = VariantsContext.useVariants("StatusBadge", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.variants[a2], v1.shapes[a3], v1.sizes[a4], if a3 ~= StatusBadgeShape.Box then nil else v1.boxSizes[a4])
end