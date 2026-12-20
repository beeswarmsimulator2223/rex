-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.Pane.usePaneVariants
-- Decompile time: 1.89 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

local function variantsFactory(a1) -- Line: 29
    return {
        common = {
            backLeading = {tag = "row align-x-center align-y-center size-1000-1000"},
            backRow = {tag = "row align-y-center size-full-1000 padding-left-xsmall radius-medium"},
            backText = {
                tag = "fill auto-y padding-x-small text-label-medium text-align-x-left text-truncate-end content-emphasis",
            },
            body = {tag = "fill size-full-0"},
            content = {tag = "col size-full-full"},
            fadingContent = {tag = "size-full-full"},
            group = {tag = "col size-full-0 auto-y"},
            groupHeader = {
                tag = "row align-y-center size-full-1000 padding-left-xsmall padding-right-small radius-medium",
            },
            groupHeaderText = {
                tag = "fill auto-y padding-x-small text-body-medium text-align-x-left text-truncate-end content-emphasis",
            },
            groupItems = {tag = "clip"},
            groupRows = {tag = "col gap-xxsmall size-full-0 auto-y"},
            header = {tag = "size-full-1600"},
            headerContent = {tag = "size-full-full padding-medium"},
            headerDivider = {tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y padding-x-large"},
            list = {tag = "col gap-xsmall size-full-0 auto-y padding-medium"},
            separator = {ZIndex = 2},
        },
        hasHeader = {
            [false] = {groupItems = {tag = "size-full-0 auto-y"}},
            [true] = {groupRows = {tag = "padding-top-xxsmall"}},
        },
    }
end

return function(a1, a2)
    -- Line: 99
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a2: boolean
    local v1 = VariantsContext.useVariants("NavigationRailPane", variantsFactory, a1)
    return composeStyleVariant(v1.common, v1.hasHeader[a2])
end