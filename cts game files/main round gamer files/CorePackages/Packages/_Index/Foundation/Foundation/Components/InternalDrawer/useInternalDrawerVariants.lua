-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.useInternalDrawerVariants
-- Decompile time: 2.33 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)
local InternalDrawerLayout = require(Foundation.Enums.InternalDrawerLayout)
local InternalDrawerSide = require(Foundation.Enums.InternalDrawerSide)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function variantsFactory(a1) -- Line: 39; upvalues: InternalDrawerLayout (val), InternalDrawerSide (val)
    local v1 = {
        innerEdge = {
            backgroundStyle = a1.Color.Stroke.Default,
            thickness = a1.Stroke.Standard,
        },
        shadow = {tag = "shadow-overlay-300"},
    }
    local v2 = {
        [InternalDrawerLayout.FullBleed] = {surface = {margin = 0}, innerEdge = {isVisible = true}},
    }
    v2[InternalDrawerLayout.Inset] = {
        surface = {tag = "stroke-standard stroke-default radius-large", margin = a1.Padding.Medium},
        innerEdge = {isVisible = false},
        shadow = {tag = "radius-large"},
    }

    return {
        common = v1,
        layout = v2,
        side = {
            [InternalDrawerSide.Start] = {
                surface = {tag = "anchor-top-left", anchorScaleX = 0, openOffsetSign = 1, hiddenOffsetSign = -1},
                innerEdge = {tag = "position-top-right anchor-top-right"},
                shadow = {tag = "anchor-top-left"},
            },
            [InternalDrawerSide.End] = {
                surface = {tag = "anchor-top-left", anchorScaleX = 1, openOffsetSign = -1, hiddenOffsetSign = 1},
                innerEdge = {tag = "position-top-left anchor-top-left"},
                shadow = {tag = "anchor-top-left"},
            },
        },
    }
end

return function(a1, a2)
    -- Line: 111
    -- upvalues: useTokens (val), VariantsContext (val), variantsFactory (val), React (val), composeStyleVariant (val)
    local u9 = VariantsContext.useVariants("InternalDrawer", variantsFactory, (useTokens()))
    return React.useMemo(
        function() -- Line: 119; upvalues: composeStyleVariant (upval), u9 (val), a1 (val), a2 (val)
            return composeStyleVariant(u9.common, u9.layout[a1], u9.side[a2])
        end,
        {u9, a1, a2}
    )
end