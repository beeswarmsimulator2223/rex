-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInputGroup.useInputGroupVariants
-- Decompile time: 1.41 ms

local Foundation = script:FindFirstAncestor("Foundation")
local InputSize = require(Foundation.Enums.InputSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
require(Foundation.Components.Types)

local function variantsFactory(a1) -- Line: 22; upvalues: InputSize (val)
    return {
        common = {
            container = {tag = "col auto-xy"},
            children = {tag = "col auto-xy"},
            legend = {tag = "auto-xy text-wrap text-align-x-left content-emphasis"},
        },
        sizes = {
            [InputSize.XSmall] = {
                container = {tag = "gap-medium"},
                children = {tag = "gap-small"},
                legend = {tag = "text-title-small"},
            },
            [InputSize.Small] = {
                container = {tag = "gap-large"},
                children = {tag = "gap-medium"},
                legend = {tag = "text-title-small"},
            },
            [InputSize.Medium] = {
                container = {tag = "gap-large"},
                children = {tag = "gap-medium"},
                legend = {tag = "text-title-medium"},
            },
        },
    }
end

return function(a1, a2) -- Line: 77; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("InputGroup", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2])
end