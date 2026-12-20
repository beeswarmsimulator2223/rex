-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Shortcut.useShortcutVariants
-- Decompile time: 2.23 ms

local Foundation = script:FindFirstAncestor("Foundation")
local IconSize = require(Foundation.Enums.IconSize)
local InputSize = require(Foundation.Enums.InputSize)
local ShortcutVariant = require(Foundation.Enums.ShortcutVariant)

require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 38; upvalues: IconSize (val), InputSize (val), ShortcutVariant (val)
    local v1 = {
        container = {tag = "auto-xy", gap = a1.Size.Size_150},
        keys = {tag = "row align-y-center auto-xy"},
        cap = {tag = "row align-x-center align-y-center auto-x"},
        capless = {tag = "row align-x-center align-y-center auto-xy"},
        text = {tag = "auto-xy text-align-x-center"},
        separator = {tag = "auto-x padding-x-xxsmall text-align-x-center content-emphasis"},
        keybinding = {tag = "auto-xy text-align-x-left content-default"},
        icon = {size = IconSize.XSmall},
        gamepadIcon = {style = a1.Color.Content.Emphasis},
    }
    local v2 = {}
    v2[InputSize.XSmall] = {
        keys = {tag = "gap-xxsmall"},
        cap = {tag = "size-400 radius-xsmall"},
        capWide = {padding = a1.Padding.XSmall},
        text = {tag = "text-caption-small"},
        separator = {tag = "size-0-400 text-label-small"},
        keybinding = {tag = "text-label-small"},
        gamepadIcon = {size = a1.Size.Size_400},
    }
    v2[InputSize.Small] = {
        keys = {tag = "gap-xsmall"},
        cap = {tag = "size-500 radius-small"},
        capWide = {padding = a1.Size.Size_150},
        text = {tag = "text-caption-small"},
        separator = {tag = "size-0-500 text-label-medium"},
        keybinding = {tag = "text-label-medium"},
        gamepadIcon = {size = a1.Size.Size_500},
    }
    v2[InputSize.Medium] = {
        container = {gap = a1.Size.Size_200},
        keys = {tag = "gap-xsmall"},
        cap = {tag = "size-600 radius-small"},
        capWide = {padding = a1.Padding.Small},
        text = {tag = "text-caption-medium"},
        separator = {tag = "size-0-600 text-label-large"},
        keybinding = {tag = "text-label-medium"},
        icon = {size = IconSize.Small},
        gamepadIcon = {size = a1.Size.Size_600},
    }
    local v3 = {}
    v3[ShortcutVariant.Standard] = {
        cap = {tag = "bg-shift-200"},
        text = {tag = "content-emphasis"},
        icon = {style = a1.Color.Content.Emphasis},
    }
    v3[ShortcutVariant.Contrast] = {
        cap = {tag = "bg-system-contrast"},
        text = {tag = "content-inverse-emphasis"},
        icon = {style = a1.Inverse.Content.Emphasis},
    }

    return {common = v1, sizes = v2, variants = v3}
end

return function(a1, a2, a3)
    -- Line: 180
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Shortcut", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.variants[a3])
end