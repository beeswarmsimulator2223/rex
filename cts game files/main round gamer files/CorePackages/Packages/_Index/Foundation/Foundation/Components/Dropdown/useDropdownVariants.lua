-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dropdown.useDropdownVariants
-- Decompile time: 3.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)

require(Foundation.Components.Types)

local ControlState = require(Foundation.Enums.ControlState)
local InputSize = require(Foundation.Enums.InputSize)
local IconSize = require(Foundation.Enums.IconSize)

require(Foundation.Enums.InputLabelSize)

local InputVariant = require(Foundation.Enums.InputVariant)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local getInputVariantsFactory = require(Foundation.Components.InputField.getInputVariantsFactory)

local function variantsFactory()
    -- Line: 45
    -- upvalues: InputSize (val), IconSize (val), ControlState (val), Dash (val)
    local v1 = {}
    v1[InputSize.XSmall] = {
        container = {tag = "gap-small size-full-600 padding-small radius-small"},
        text = {tag = "text-body-small"},
        arrow = {size = IconSize.XSmall},
    }
    v1[InputSize.Small] = {
        container = {tag = "gap-small size-full-800 padding-medium radius-medium"},
        text = {tag = "text-body-small"},
        arrow = {size = IconSize.Small},
    }
    v1[InputSize.Medium] = {
        container = {tag = "gap-small size-full-1000 padding-medium radius-medium"},
        text = {tag = "text-body-medium"},
        arrow = {size = IconSize.Medium},
    }
    v1[InputSize.Large] = {
        container = {tag = "gap-small size-full-1200 padding-medium radius-medium"},
        text = {tag = "text-body-large"},
        arrow = {size = IconSize.Large},
    }
    local v2 = {
        [ControlState.Disabled] = {text = {tag = "content-muted"}},
        [ControlState.Initialize] = {text = {tag = "content-default"}},
        [ControlState.Default] = nil,
        [ControlState.Hover] = nil,
        [ControlState.Pressed] = nil,
    }

    return {
        common = {
            container = {tag = "row flex-x-between align-y-center"},
            text = {tag = "shrink auto-xy text-truncate-split content-emphasis"},
        },
        sizes = v1,
        states = v2,
        placeholderStates = Dash.map(
            v2,
            function(a1) -- Line: 102; upvalues: Dash (upval)
                return Dash.join(
                    a1,
                    {text = {tag = "content-muted"}}
                )
            end
        ),
    }
end

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 116
    -- upvalues: VariantsContext (val), variantsFactory (val), getInputVariantsFactory (val), InputVariant (val)
    -- upvalues: composeStyleVariant (val)
    -- types: a5: boolean, a6: boolean, a7: boolean, a8: boolean
    local v1 = VariantsContext.useVariants("Dropdown", variantsFactory, a1)
    local v2 = VariantsContext.useVariants("InputField", getInputVariantsFactory, a1)
    local variants = v2.variants
    local v3 = variants[a3 or InputVariant.Standard]

    return composeStyleVariant(
        v2.common,
        v1.common,
        v2.sizes[a2],
        v1.sizes[a2],
        if a3 == InputVariant.Utility then {} else v3,
        v2.hoverState[a8],
        v2.focusedState[a7],
        v2.errorState[a6],
        if not a5 then v1.states[a4] else v1.placeholderStates[a4],
        if a3 ~= InputVariant.Utility then {} else v3
    )
end