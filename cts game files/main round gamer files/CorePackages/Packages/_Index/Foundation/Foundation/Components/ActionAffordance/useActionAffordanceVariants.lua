-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ActionAffordance.useActionAffordanceVariants
-- Decompile time: 5.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Components.Types)

local IconSize = require(Foundation.Enums.IconSize)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)

require(Foundation.Providers.Style.Tokens)

local Constants = require(Foundation.Constants)
local getSharedVariants = require(Foundation.Components.Button.getSharedVariants)

local function u51(a1)
    -- Line: 45
    -- upvalues: getSharedVariants (val), InputSize (val), IconSize (val), ActionAffordanceVariant (val), Dash (val)
    -- upvalues: ColorNamespace (val), Constants (val)
    local u5 = getSharedVariants(a1)

    local function squareSize(a1) -- Line: 54; upvalues: u5 (val)
        local height = u5.sizes[a1].container.height
        return UDim2.fromOffset(height, height)
    end

    local v1 = {}
    local v2 = {}
    local XSmall = InputSize.XSmall
    local v3 = {}
    local v4 = {}
    local height = u5.sizes[InputSize.XSmall].container.height
    v4.size = UDim2.fromOffset(height, height)
    v4.padding = UDim.new(0, a1.Size.Size_100)
    v3.container = v4
    v3.content = {iconSize = IconSize.Small}
    v2[XSmall] = v3
    local Small = InputSize.Small
    v3 = {}
    v4 = {}
    local height_2 = u5.sizes[InputSize.Small].container.height
    v4.size = UDim2.fromOffset(height_2, height_2)
    v4.padding = UDim.new(0, a1.Size.Size_150)
    v3.container = v4
    v3.content = {iconSize = IconSize.Medium}
    v2[Small] = v3
    local Medium = InputSize.Medium
    v3 = {}
    v4 = {}
    local height_3 = u5.sizes[InputSize.Medium].container.height
    v4.size = UDim2.fromOffset(height_3, height_3)
    v4.padding = UDim.new(0, a1.Size.Size_200)
    v3.container = v4
    v3.content = {iconSize = IconSize.Large}
    v2[Medium] = v3
    v1[true] = v2
    v2 = {}
    v2[InputSize.XSmall] = {content = {iconSize = IconSize.XSmall}}
    v2[InputSize.Small] = {content = {iconSize = IconSize.Small}}
    v2[InputSize.Medium] = {content = {iconSize = IconSize.Large}}
    v1[false] = v2
    local v5 = {}
    v5[ActionAffordanceVariant.OverMedia] = (Dash.map(
        ColorNamespace,
        function() -- Line: 97; upvalues: a1 (val)
            return {
                container = {tag = "bg-over-media-0"},
                content = {style = a1.Color.Content.Emphasis},
            }
        end
    ))
    v2 = Dash.map(
        ColorNamespace,
        function(a1_2) -- Line: 105; upvalues: Constants (upval), a1 (val)
            return {
                container = {
                    stateLayer = {mode = Constants.COLOR_NAMESPACE_TO_STATE_LAYER_MODE[false][a1_2]},
                },
                content = {style = a1[a1_2].Content.Emphasis},
            }
        end
    )
    v5[ActionAffordanceVariant.Utility] = v2
    v5[ActionAffordanceVariant.UtilityCompact] = v2
    local v6 = {}
    v6[true] = {container = {radius = a1.Radius.Medium}}
    v6[false] = {container = {radius = a1.Radius.XSmall}}
    v3 = {}
    v3[true] = {container = {radius = a1.Radius.Circle}}
    v3[false] = {}

    return {
        common = {container = {tag = "row align-x-center align-y-center auto-xy clip"}},
        types = v5,
        sizes = v1,
        padding = v6,
        circular = v3,
    }
end

return function(a1, a2, a3, a4, a5)
    -- Line: 137
    -- upvalues: VariantsContext (val), u51 (val), ActionAffordanceVariant (val), composeStyleVariant (val)
    -- upvalues: ColorNamespace (val)
    -- types: a5: boolean
    local v1 = VariantsContext.useVariants("ActionAffordance", u51, a1)
    local v2 = a3 == ActionAffordanceVariant.OverMedia
    local v3 = a3 ~= ActionAffordanceVariant.UtilityCompact

    return composeStyleVariant(v1.common, v1.types[a3][a4 or ColorNamespace.Color], v1.sizes[v3][a2], v1.padding[v3], v1.circular[v2 or a5])
end