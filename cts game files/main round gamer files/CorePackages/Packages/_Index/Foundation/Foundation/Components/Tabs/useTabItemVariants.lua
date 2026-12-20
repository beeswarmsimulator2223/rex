-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tabs.useTabItemVariants
-- Decompile time: 2.83 ms

local Foundation = script:FindFirstAncestor("Foundation")
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local InputSize = require(Foundation.Enums.InputSize)
local IconSize = require(Foundation.Enums.IconSize)

local function variantsFactory(a1) -- Line: 33; upvalues: InputSize (val), IconSize (val)
    local v1 = {}
    v1[InputSize.XSmall] = {
        text = {tag = "size-0-400 text-label-small"},
        content = {tag = "padding-y-small"},
        icon = {size = IconSize.XSmall},
    }
    v1[InputSize.Small] = {
        text = {tag = "size-0-600 text-label-medium"},
        content = {tag = "padding-y-small"},
        icon = {size = IconSize.Medium},
    }
    v1[InputSize.Medium] = {
        text = {tag = "size-0-600 text-label-medium"},
        content = {tag = "padding-y-medium"},
        icon = {size = IconSize.Medium},
    }
    v1[InputSize.Large] = {
        text = {tag = "size-0-600 text-label-medium"},
        content = {tag = "padding-y-xlarge"},
        icon = {size = IconSize.Medium},
    }
    local v2 = {
        [InputSize.XSmall] = {content = {tag = "padding-x-xsmall"}},
        [InputSize.Small] = {content = {tag = "padding-x-small"}},
        [InputSize.Medium] = {content = {tag = "padding-x-medium"}},
        [InputSize.Large] = {content = {tag = "padding-x-large"}},
    }
    local v3 = {[false] = {container = {tag = "auto-xy"}, content = {tag = "size-0-0 auto-xy"}}}
    v3[true] = {
        container = {tag = "grow auto-xy"},
        content = {tag = "auto-y", Size = UDim2.fromScale(1, 0)},
    }

    return {
        common = {text = {tag = "auto-x"}, content = {tag = "row align-x-center align-y-center gap-small"}},
        sizes = v1,
        isFill = v3,
        paddings = v2,
    }
end

return function(a1, a2, a3)
    -- Line: 82
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a3: boolean
    local v1 = VariantsContext.useVariants("Tab", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.isFill[a3], v1.paddings[a2])
end