-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Divider.useDividerVariants
-- Decompile time: 2.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local DividerVariant = require(Foundation.Enums.DividerVariant)
local Orientation = require(Foundation.Enums.Orientation)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 26; upvalues: Orientation (val), DividerVariant (val)
    local v1 = {
        container = {tag = "col"},
        stroke = {backgroundStyle = a1.Color.Stroke.Default},
        line = {
            tag = "size-full-200",
            position = UDim2.fromOffset(0, a1.Size.Size_50),
            backgroundStyle = a1.Color.Common.HeavyDivider,
        },
    }
    local v2 = {}
    v2[Orientation.Horizontal] = {
        container = {tag = "size-full-0 auto-y"},
        stroke = {Size = UDim2.new(1, 0, 0, a1.Stroke.Standard)},
    }
    v2[Orientation.Vertical] = {
        container = {tag = "size-0-full auto-x"},
        stroke = {Size = UDim2.new(0, a1.Stroke.Standard, 1, 0)},
    }

    return {
        common = v1,
        padding = {
            [DividerVariant.Inset] = {container = {tag = "padding-x-xlarge"}},
            [DividerVariant.InsetLeft] = {container = {tag = "padding-left-xlarge"}},
            [DividerVariant.InsetRight] = {container = {tag = "padding-right-xlarge"}},
        },
        orientation = v2,
    }
end

return function(a1, a2, a3)
    -- Line: 81
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val), Orientation (val)
    local v1 = VariantsContext.useVariants("Divider", variantsFactory, a1)
    return composeStyleVariant(
        v1.common,
        if a3 ~= Orientation.Horizontal then {} else v1.padding[a2],
        v1.orientation[a3]
    )
end