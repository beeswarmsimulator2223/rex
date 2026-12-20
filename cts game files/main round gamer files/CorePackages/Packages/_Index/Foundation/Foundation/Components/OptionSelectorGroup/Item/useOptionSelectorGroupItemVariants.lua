-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OptionSelectorGroup.Item.useOptionSelectorGroupItemVariants
-- Decompile time: 4.65 ms

local Foundation = script:FindFirstAncestor("Foundation")
local IconSize = require(Foundation.Enums.IconSize)

require(Foundation.Enums.InputSize)

local OptionSelectorGroupSize = require(Foundation.Enums.OptionSelectorGroupSize)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local Orientation = require(Foundation.Enums.Orientation)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function groupSizeVariantsFactory(a1)
    -- Line: 58
    -- upvalues: IconSize (val), OptionSelectorGroupSize (val), composeStyleVariant (val)
    local Emphasis = a1.Color.Content.Emphasis
    local Default = a1.Color.Content.Default
    local v1 = {
        container = {tag = "padding-xlarge radius-medium", radius = a1.Radius.Medium},
        icon = {size = IconSize.Medium, extent = a1.Size.Size_500},
        label = {tag = "text-title-medium"},
        metadata = {tag = "text-caption-medium"},
        description = {tag = "text-body-medium"},
    }
    local v2 = {
        container = {tag = "padding-large radius-medium", radius = a1.Radius.Medium},
        icon = {size = IconSize.Small, extent = a1.Size.Size_400},
        label = {tag = "text-title-small"},
        metadata = {tag = "text-caption-small"},
        description = {tag = "text-body-small"},
    }
    local v3 = {
        [OptionSelectorGroupSize.XSmall] = {
            container = {tag = "padding-medium radius-small", radius = a1.Radius.Small},
            icon = {size = IconSize.XSmall, extent = a1.Size.Size_300},
            label = {tag = "text-title-small"},
            metadata = {tag = "text-caption-small"},
            description = {tag = "text-body-small"},
        },
        [OptionSelectorGroupSize.Small] = v2,
        [OptionSelectorGroupSize.Medium] = v1,
    }
    local v4 = {
        label = {tag = "size-full-0 auto-y"},
        metadata = {tag = "size-full-0 auto-y"},
        description = {tag = "size-full-0 auto-y"},
    }
    local v5 = {
        common = {
            container = {tag = "col align-x-left align-y-center gap-xsmall"},
            content = Emphasis,
            supportingContent = Default,
            label = {tag = "content-emphasis"},
            metadata = {tag = "content-default"},
            description = {tag = "content-default"},
        },
        sizes = v3,
        layouts = {
            Inline = composeStyleVariant(
                {
                    container = {tag = "size-full-0 auto-y"},
                    itemInner = {tag = "row align-y-center gap-small size-full-0 auto-y"},
                    textContainer = {tag = "col fill gap-xsmall size-full-0 auto-y"},
                },
                v4
            ),
            StackedFill = composeStyleVariant(
                {
                    container = {tag = "fill auto-y"},
                    itemInner = {tag = "col gap-small size-full-0 auto-y"},
                    textContainer = {tag = "col gap-xsmall size-full-0 auto-y"},
                },
                v4
            ),
            StackedFit = composeStyleVariant(
                {
                    container = {tag = "auto-xy"},
                    itemInner = {tag = "col gap-small auto-xy"},
                    textContainer = {tag = "col gap-xsmall auto-xy"},
                },
                {
                    label = {tag = "auto-xy"},
                    metadata = {tag = "auto-xy"},
                    description = {tag = "auto-xy"},
                }
            ),
        },
    }
    local v6 = {}
    v6[false] = {container = {stroke = a1.Color.Stroke.Emphasis}}
    v6[true] = {container = {stroke = a1.Color.System.Contrast}}
    v5.selection = v6

    return v5
end

local function variantsFactory(a1) -- Line: 170; upvalues: groupSizeVariantsFactory (val)
    return {groupSize = groupSizeVariantsFactory(a1)}
end

return function(a1, a2, a3, a4, a5)
    -- Line: 176
    -- upvalues: VariantsContext (val), variantsFactory (val), Orientation (val), FillBehavior (val)
    -- upvalues: composeStyleVariant (val)
    -- types: a5: boolean?
    local groupSize = VariantsContext.useVariants("OptionSelectorGroupItem", variantsFactory, a1).groupSize
    local v1 = false

    if a3 == Orientation.Vertical then
        v1 = a4 == FillBehavior.Fit
    end

    return (composeStyleVariant(groupSize.common, groupSize.sizes[a2], if a3 ~= Orientation.Horizontal then if not v1 then groupSize.layouts.StackedFill else groupSize.layouts.StackedFit else groupSize.layouts.Inline, groupSize.selection[a5 == true]))
end