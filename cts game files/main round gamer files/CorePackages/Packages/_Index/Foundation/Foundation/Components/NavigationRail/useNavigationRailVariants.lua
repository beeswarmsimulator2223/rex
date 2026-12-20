-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.useNavigationRailVariants
-- Decompile time: 1.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 29
    local v1 = a1.Size.Size_100 * 64
    local Size_1800 = a1.Size.Size_1800

    return {
        common = {
            block = {tag = "col size-full-0 auto-y"},
            body = {tag = "fill size-full-0"},
            column = {tag = "col flex-y-between auto-y"},
            container = {tag = "clip"},
            content = {tag = "col clip"},
            edge = {AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0)},
            footerItems = {
                tag = "col gap-small size-full-0 auto-y padding-x-medium padding-bottom-small padding-top-xxsmall",
            },
            header = {tag = "col size-full-0 auto-y padding-x-medium padding-y-small"},
            items = {
                tag = "col gap-small size-full-0 auto-y padding-x-medium",
                heldWidth = v1 - 2 * a1.Size.Size_300,
            },
            labeledFooterItems = {tag = "col gap-small size-full-0 auto-y padding-bottom-small"},
            labeledList = {tag = "col gap-small size-full-0 auto-y"},
            widths = {collapsed = Size_1800, expanded = v1},
        },
        collapsed = {[false] = {container = {width = v1}}, [true] = {container = {width = Size_1800}}},
    }
end

return function(a1, a2)
    -- Line: 99
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a2: boolean
    local v1 = VariantsContext.useVariants("NavigationRail", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.collapsed[a2])
end