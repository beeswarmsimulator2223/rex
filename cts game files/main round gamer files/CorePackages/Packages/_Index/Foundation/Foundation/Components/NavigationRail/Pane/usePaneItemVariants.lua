-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.Pane.usePaneItemVariants
-- Decompile time: 2.83 ms

local Foundation = script:FindFirstAncestor("Foundation")
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function depthIndents(a1) -- Line: 17
    return {a1.Size.Size_300, a1.Size.Size_800, a1.Size.Size_1300}
end

local function variantsFactory(a1) -- Line: 25
    local function indent(a1_2) -- Line: 26; upvalues: a1 (val); types: a1_2: number
        return {
            container = {
                padding = {
                    left = UDim.new(0, a1_2),
                    right = UDim.new(0, a1.Size.Size_300),
                },
            },
        }
    end

    local v1 = {a1.Size.Size_300, a1.Size.Size_800, a1.Size.Size_1300}
    local v2 = {}

    for i, j in v1 do
        v2[i - 1] = (indent(j))
    end

    return {
        common = {
            container = {tag = "row align-y-center gap-small size-full-1000 radius-medium clip"},
            text = {tag = "fill auto-y text-body-medium text-align-x-left text-truncate-end"},
        },
        depths = v2,
        active = {
            [false] = {text = {tag = "content-default"}},
            [true] = {container = {tag = "bg-shift-200"}, text = {tag = "content-emphasis"}},
        },
    }
end

return function(a1, a2, a3)
    -- Line: 66
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a2: number, a3: boolean
    local v1 = VariantsContext.useVariants("NavigationRailPaneItem", variantsFactory, a1)
    local v2 = {a1.Size.Size_300, a1.Size.Size_800, a1.Size.Size_1300}

    return composeStyleVariant(v1.common, v1.depths[math.clamp(a2, 0, #v2 - 1)], v1.active[a3])
end