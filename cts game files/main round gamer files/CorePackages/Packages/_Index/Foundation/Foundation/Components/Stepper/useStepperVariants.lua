-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Stepper.useStepperVariants
-- Decompile time: 4.74 ms

local Foundation = script:FindFirstAncestor("Foundation")
local IconSize = require(Foundation.Enums.IconSize)
local InputSize = require(Foundation.Enums.InputSize)
local StepperStepState = require(Foundation.Enums.StepperStepState)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Components.Types)

local function variantsFactory(a1) -- Line: 33; upvalues: InputSize (val), IconSize (val), StepperStepState (val)
    local v1 = {}
    v1[InputSize.XSmall] = {
        content = {
            tag = "size-0-800",
            padding = {
                left = UDim.new(0, a1.Padding.XSmall),
                right = UDim.new(0, a1.Padding.Small),
                top = UDim.new(0, a1.Size.Size_250),
                bottom = UDim.new(0, a1.Size.Size_250),
            },
        },
        textColumn = {padding = {left = UDim.new(0, a1.Size.Size_250)}},
        indicatorInner = {tag = "size-300-300"},
        index = {tag = "text-caption-small"},
        label = {tag = "text-label-small"},
        description = {tag = "text-body-small"},
        icon = {size = IconSize.XSmall},
    }
    v1[InputSize.Small] = {
        content = {
            tag = "size-0-1000",
            padding = {
                left = UDim.new(0, a1.Size.Size_150),
                right = UDim.new(0, a1.Size.Size_300),
                top = UDim.new(0, a1.Size.Size_300),
                bottom = UDim.new(0, a1.Size.Size_300),
            },
        },
        textColumn = {padding = {left = UDim.new(0, a1.Gap.Medium)}},
        indicatorInner = {tag = "size-400-400"},
        index = {tag = "text-caption-medium"},
        label = {tag = "text-label-small"},
        description = {tag = "text-body-small"},
        icon = {size = IconSize.Small},
    }
    v1[InputSize.Medium] = {
        content = {
            tag = "size-0-1200",
            padding = {
                left = UDim.new(0, a1.Padding.Small),
                right = UDim.new(0, a1.Padding.Large),
                top = UDim.new(0, a1.Size.Size_350),
                bottom = UDim.new(0, a1.Size.Size_350),
            },
        },
        textColumn = {padding = {left = UDim.new(0, a1.Gap.Medium)}},
        indicatorInner = {tag = "size-500-500"},
        index = {tag = "text-caption-large"},
        label = {tag = "text-label-medium"},
        description = {tag = "text-body-medium"},
        icon = {size = IconSize.Medium},
    }

    return {
        common = {
            container = {tag = "auto-xy"},
            label = {tag = "auto-xy text-align-x-left content-emphasis"},
            description = {tag = "auto-xy text-align-x-left"},
            textColumn = {tag = "col auto-xy"},
            content = {tag = "row align-y-center auto-xy"},
            index = {tag = "auto-xy text-align-x-center text-align-y-center"},
            indicatorOuter = {tag = "row align-x-center align-y-center auto-xy"},
            indicatorInner = {tag = "row align-x-center align-y-center radius-circle"},
        },
        sizes = v1,
        isFill = {[false] = {}, [true] = {container = {tag = "grow"}}},
        stepStates = {
            [StepperStepState.Complete] = {indicatorInner = {tag = "bg-system-contrast"}, description = {tag = "content-default"}},
            [StepperStepState.Current] = {
                indicatorInner = {tag = "bg-system-contrast"},
                description = {tag = "content-emphasis"},
                index = {tag = "content-inverse-emphasis"},
            },
            [StepperStepState.Incomplete] = {
                indicatorInner = {tag = "bg-shift-300"},
                description = {tag = "content-default"},
                index = {tag = "content-default"},
            },
        },
    }
end

return function(a1, a2, a3, a4)
    -- Line: 129
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a4: boolean
    local v1 = VariantsContext.useVariants("Stepper", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.sizes[a2], v1.isFill[a4], v1.stepStates[a3])
end