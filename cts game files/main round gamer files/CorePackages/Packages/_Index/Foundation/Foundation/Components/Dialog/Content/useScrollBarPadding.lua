-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.Content.useScrollBarPadding
-- Decompile time: 1.39 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local isScrollingFrameOverflowingY = require(Foundation.Utility.isScrollingFrameOverflowingY)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function() -- Line: 9; upvalues: React (val), useTokens (val), isScrollingFrameOverflowingY (val)
    local v1, u4 = React.useState(false)
    local u6 = useTokens()
    local v2, u11 = React.useBinding(0)
    local useCallback = React.useCallback
    local v3 = {u6.Size.Size_150}

    return v1, v2,
        (useCallback(
            function(a1)
                -- Line: 14
                -- upvalues: isScrollingFrameOverflowingY (upval), u4 (val), u11 (val), u6 (val)
                -- types: a1: userdata
                local v1 = isScrollingFrameOverflowingY(a1, 1)
                u4(v1)
                u11(if not v1 then 0 else u6.Size.Size_150)
            end,
            v3
        ))
end