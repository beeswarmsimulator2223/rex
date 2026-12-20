-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputField.getInputVariantsFactory
-- Decompile time: 3.88 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)

require(Foundation.Components.Types)

local InputSize = require(Foundation.Enums.InputSize)
local InputVariant = require(Foundation.Enums.InputVariant)

require(Foundation.Enums.IconSize)

local Radius = require(Foundation.Enums.Radius)
require(Foundation.Utility.composeStyleVariant)
require(Foundation.Providers.Style.Tokens)

return function(a1) -- Line: 40; upvalues: InputSize (val), InputVariant (val), Dash (val), Radius (val)
    local v1 = {
        container = {
            fgStyle = a1.Color.Shift.Shift_200,
            strokeStyle = a1.Color.Stroke.Emphasis,
            strokeThickness = a1.Stroke.Standard,
        },
    }
    local v2 = {
        [InputSize.XSmall] = {container = {tag = "size-full-600"}},
        [InputSize.Small] = {container = {tag = "size-full-800"}},
        [InputSize.Medium] = {container = {tag = "size-full-1000"}},
        [InputSize.Large] = {container = {tag = "size-full-1200"}},
    }
    local v3 = {[InputVariant.Standard] = {}}
    v3[InputVariant.Contrast] = {
        container = {
            fgStyle = a1.Color.Shift.Shift_300,
            bgStyle = a1.Color.Shift.Shift_200,
            strokeStyle = Dash.None,
        },
    }
    v3[InputVariant.Utility] = {
        container = {fgStyle = Dash.None, bgStyle = Dash.None, strokeStyle = Dash.None},
    }
    local v4 = {}
    v4[true] = {container = {strokeStyle = a1.Color.System.Alert}}
    v4[false] = {}
    local v5 = {}
    v5[true] = {
        container = {
            strokeStyle = a1.Color.System.Emphasis,
            strokeThickness = a1.Stroke.Standard * 2,
        },
    }
    v5[false] = {}
    local v6 = {}
    v6[true] = {container = {strokeThickness = a1.Stroke.Standard * 2}}
    v6[false] = {}

    return {
        common = v1,
        sizes = v2,
        variants = v3,
        defaultRadius = {
            [InputSize.XSmall] = {container = {tag = {["radius-small"] = true}}},
            [InputSize.Small] = {container = {tag = {["radius-medium"] = true}}},
            [InputSize.Medium] = {container = {tag = {["radius-medium"] = true}}},
            [InputSize.Large] = {container = {tag = {["radius-medium"] = true}}},
        },
        radius = {
            [Radius.None] = {container = {tag = {["radius-none"] = true}}},
            [Radius.XSmall] = {container = {tag = {["radius-xsmall"] = true}}},
            [Radius.Small] = {container = {tag = {["radius-small"] = true}}},
            [Radius.Medium] = {container = {tag = {["radius-medium"] = true}}},
            [Radius.Large] = {container = {tag = {["radius-large"] = true}}},
        },
        errorState = v4,
        focusedState = v5,
        hoverState = v6,
    }
end