-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.DialogProvider
-- Decompile time: 2.56 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.DialogSize)

local getResponsiveSize = require(script.Parent.getResponsiveSize)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useTokens = require(Foundation.Providers.Style.useTokens)
local DialogContext = require(script.Parent.DialogContext)

return function(a1)
    -- Line: 23
    -- upvalues: useOverlay (val), useTokens (val), React (val), getResponsiveSize (val), DialogContext (val)
    -- types: a1: table
    local u2 = useOverlay()
    local u4 = useTokens()
    local u8, u9 = React.useState(function()
        -- Line: 27
        -- upvalues: u2 (val), getResponsiveSize (upval), a1 (val), u4 (val)
        if u2 then
            return getResponsiveSize(u2.AbsoluteSize.X, a1.size, u4)
        end

        return a1.responsiveSize or a1.size
    end)
    local u13, u14 = React.useState(a1.hasHeroMedia)
    local u18 = React.useRef(nil)
    local u22, u23 = React.useState(nil)

    return React.createElement(
        DialogContext.Provider,
        {
            value = React.useMemo(
                function()
                    -- Line: 41
                    -- upvalues: a1 (val), u8 (val), u9 (val), u13 (val), u14 (val), u18 (val), u22 (val), u23 (val)
                    return {
                        size = a1.size,
                        responsiveSize = u8,
                        setResponsiveSize = u9,
                        hasHeroMedia = u13,
                        setHasHeroMedia = u14,
                        testId = a1.testId,
                        closeAffordanceRef = u18,
                        contentStartRef = u22,
                        setContentStartRef = u23,
                    }
                end,
                {a1.size, u8, u13, a1.testId, u22}
            ),
        },
        a1.children
    )
end