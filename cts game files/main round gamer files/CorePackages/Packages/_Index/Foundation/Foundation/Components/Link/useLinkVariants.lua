-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Link.useLinkVariants
-- Decompile time: 2.06 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)
local LinkVariant = require(Foundation.Enums.LinkVariant)
local TextOverflow = require(Foundation.Enums.TextOverflow)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

require(Foundation.Providers.Style.Tokens)

local function variantsFactory(a1) -- Line: 29; upvalues: LinkVariant (val), InputSize (val), TextOverflow (val)
    local v1 = {}
    v1[LinkVariant.Standard] = {content = {style = a1.Color.Content.Emphasis}}
    v1[LinkVariant.Inverse] = {content = {style = a1.Inverse.Content.Default}}

    return {
        common = {container = {tag = "row align-y-center"}},
        variants = v1,
        sizes = {
            [InputSize.XSmall] = {text = {tag = "text-body-small"}},
            [InputSize.Small] = {text = {tag = "text-body-small"}},
            [InputSize.Medium] = {text = {tag = "text-body-medium"}},
            [InputSize.Large] = {text = {tag = "text-body-large"}},
        },
        textOverflows = {
            [TextOverflow.None] = {container = {tag = "auto-xy"}, text = {tag = "auto-xy"}},
            [TextOverflow.Wrap] = {
                container = {tag = "size-full-0 auto-y"},
                text = {tag = "size-full-0 auto-y text-wrap text-align-x-left"},
            },
            [TextOverflow.Truncate] = {
                container = {tag = "size-full-0 auto-y"},
                text = {tag = "size-full-0 auto-y text-align-x-left text-truncate-end"},
            },
            [TextOverflow.TruncateSplit] = {
                container = {tag = "size-full-0 auto-y"},
                text = {tag = "size-full-0 auto-y text-align-x-left text-truncate-split"},
            },
        },
    }
end

return function(a1, a2, a3, a4)
    -- Line: 82
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Link", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.variants[a3], v1.sizes[a2], v1.textOverflows[a4])
end