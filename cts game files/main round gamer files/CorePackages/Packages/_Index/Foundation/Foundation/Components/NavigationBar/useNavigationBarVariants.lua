-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationBar.useNavigationBarVariants
-- Decompile time: 3.56 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)
local Orientation = require(Foundation.Enums.Orientation)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
require(Foundation.Components.Types)

local function variantsFactory(a1) -- Line: 37; upvalues: Orientation (val), BreakpointConfig (val), Breakpoint (val)
    local v1 = {
        [Orientation.Horizontal] = {tab = {tag = "fill auto-y"}},
        [Orientation.Vertical] = {
            container = {tag = "auto-xy"},
            capsule = {
                tag = "auto-xy padding-y-xxsmall stroke-standard stroke-position-outer stroke-default radius-circle bg-over-media-100",
            },
            tabs = {tag = "col auto-xy padding-y-xxsmall"},
            tab = {tag = "size-1200-0 auto-y"},
            tabContent = {tag = "align-y-center"},
            indicator = {
                tag = "radius-circle",
                backgroundStyle = a1.Color.Shift.Shift_200,
                overhang = a1.Padding.XXSmall,
                inset = a1.Padding.XXSmall,
            },
        },
    }
    local v2 = {}
    v2[true] = {
        container = {tag = "size-full-0 auto-y", backgroundStyle = a1.Color.Common.NavigationBar},
        tabs = {
            tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y margin-x-small",
            sizeConstraint = {
                MaxSize = Vector2.new(BreakpointConfig.widths[Breakpoint.Small], (1 / 0)),
            },
        },
        tabContent = {
            tag = "gap-xxsmall size-full-0 auto-y",
            padding = {
                top = UDim.new(0, a1.Padding.XXSmall + a1.Padding.Small),
                bottom = UDim.new(0, a1.Padding.XXSmall + a1.Padding.Small),
            },
        },
        indicator = {tag = "radius-circle bg-system-contrast", ZIndex = 3, thickness = a1.Size.Size_50},
    }
    v2[false] = {
        container = {tag = "size-full-0 auto-y margin-x-small"},
        capsule = {
            tag = "position-top-center anchor-top-center size-full-0 auto-y padding-x-medium padding-y-xsmall stroke-standard stroke-default radius-circle bg-over-media-100",
        },
        tabs = {
            tag = "size-full-0 auto-y",
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, a1.Size.Size_150),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
        },
        tabContent = {tag = "align-y-center"},
        indicator = {
            tag = "radius-circle",
            backgroundStyle = a1.Color.Shift.Shift_200,
            overhang = a1.Size.Size_200,
        },
    }

    return {
        common = {
            tabContent = {tag = "col align-x-center"},
            media = {tag = "size-600"},
            label = {
                tag = "size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end content-emphasis",
            },
            indicator = {overhang = 0, inset = 0},
        },
        orientation = v1,
        docked = v2,
        labels = {
            [true] = {tabContent = {tag = "gap-xsmall size-full-1400"}},
            [false] = {tabContent = {tag = "size-full-1200"}},
        },
    }
end

return function(a1, a2, a3, a4)
    -- Line: 156
    -- upvalues: VariantsContext (val), variantsFactory (val), Orientation (val), composeStyleVariant (val)
    -- types: a3: boolean, a4: boolean
    local v1 = VariantsContext.useVariants("NavigationBar", variantsFactory, a1)
    local v2 = a2 == Orientation.Vertical

    return composeStyleVariant(
        v1.common,
        v1.orientation[a2],
        if not v2 then v1.docked[a3] else {},
        if v2 then
            v1.labels[a4 and not v2]
        else
            if a3 then {} else v1.labels[a4 and not v2]
    )
end