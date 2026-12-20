-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CloseAffordance.useCloseAffordanceVariants
-- Decompile time: 6.89 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Components.Types)

local IconSize = require(Foundation.Enums.IconSize)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)

require(Foundation.Providers.Style.Tokens)

local Constants = require(Foundation.Constants)
local getSharedVariants = require(Foundation.Components.Button.getSharedVariants)

local function u51(a1)
    -- Line: 45
    -- upvalues: getSharedVariants (val), InputSize (val), IconSize (val), CloseAffordanceVariant (val), Dash (val)
    -- upvalues: ColorNamespace (val), Constants (val)
    local v1 = getSharedVariants(a1)
    local v2 = {}
    local v3 = {}
    v3[InputSize.XSmall] = {
        container = {
            size = UDim2.fromOffset(v1.sizes[InputSize.XSmall].container.height, v1.sizes[InputSize.XSmall].container.height),
            padding = UDim.new(0, a1.Size.Size_100),
        },
        content = {iconSize = IconSize.Small},
    }
    v3[InputSize.Small] = {
        container = {
            size = UDim2.fromOffset(v1.sizes[InputSize.Small].container.height, v1.sizes[InputSize.Small].container.height),
            padding = UDim.new(0, a1.Size.Size_150),
        },
        content = {iconSize = IconSize.Medium},
    }
    v3[InputSize.Medium] = {
        container = {
            size = UDim2.fromOffset(v1.sizes[InputSize.Medium].container.height, v1.sizes[InputSize.Medium].container.height),
            padding = UDim.new(0, a1.Size.Size_200),
        },
        content = {iconSize = IconSize.Large},
    }
    v2[true] = v3
    v3 = {}
    v3[InputSize.XSmall] = {content = {iconSize = IconSize.XSmall}}
    v3[InputSize.Small] = {content = {iconSize = IconSize.Small}}
    v3[InputSize.Medium] = {content = {iconSize = IconSize.Large}}
    v2[false] = v3
    local v4 = {}
    v4[CloseAffordanceVariant.OverMedia] = (Dash.map(
        ColorNamespace,
        function() -- Line: 101; upvalues: a1 (val)
            return {
                container = {tag = "bg-over-media-100"},
                content = {style = a1.Color.Content.Emphasis},
            }
        end
    ))
    v4[CloseAffordanceVariant.Utility] = (Dash.map(
        ColorNamespace,
        function(a1_2) -- Line: 107; upvalues: Constants (upval), a1 (val)
            return {
                container = {
                    stateLayer = {mode = Constants.COLOR_NAMESPACE_TO_STATE_LAYER_MODE[false][a1_2]},
                },
                content = {style = a1[a1_2].Content.Emphasis},
            }
        end
    ))
    v3 = {}
    v3[true] = {container = {radius = a1.Radius.Medium}}
    v3[false] = {container = {radius = 0}}
    local v5 = {}
    v5[true] = {container = {radius = a1.Radius.Circle}}
    v5[false] = {}

    return {
        common = {container = {tag = "row align-x-center align-y-center auto-xy clip"}},
        types = v4,
        sizes = v2,
        padding = v3,
        circular = v5,
    }
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 138
    -- upvalues: VariantsContext (val), u51 (val), CloseAffordanceVariant (val), composeStyleVariant (val)
    -- upvalues: ColorNamespace (val)
    -- types: a5: boolean, a6: boolean
    local v1 = VariantsContext.useVariants("CloseAffordance", u51, a1)
    local v2 = true

    if a3 ~= CloseAffordanceVariant.OverMedia then
        v2 = a6
    end

    return composeStyleVariant(v1.common, v1.types[a3][a4 or ColorNamespace.Color], v1.sizes[a5][a2], v1.padding[a5], v1.circular[v2])
end