-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInput.useInputVariants
-- Decompile time: 2.36 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local InputSize = require(Foundation.Enums.InputSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 27; upvalues: InputSize (val)
    local v1 = math.ceil(a1.Stroke.Standard)
    return {
        common = {
            container = {tag = "row align-x-left align-y-top auto-xy", padding = UDim.new(0, v1)},
            input = {stroke = {thickness = v1}},
        },
        sizes = {
            [InputSize.XSmall] = {container = {tag = "gap-medium"}},
            [InputSize.Small] = {container = {tag = "gap-medium"}},
            [InputSize.Medium] = {container = {tag = "gap-medium"}},
            [InputSize.Large] = {container = {tag = "gap-medium"}},
        },
        labelPosition = {
            [Enum.HorizontalAlignment.Left] = {container = {tag = "flex-x-between size-full-0"}},
            [Enum.HorizontalAlignment.Right] = {container = {tag = ""}},
        },
    }
end

return function(a1, a2, a3)
    -- Line: 52
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("InternalInput", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.labelPosition[a3])
end