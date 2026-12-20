-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Overlay.useOverlay
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local OverlayContext = require(script.Parent.OverlayContext)

return function() -- Line: 8; upvalues: React (val), OverlayContext (val)
    local u3 = React.useContext(OverlayContext)
    local useLayoutEffect = React.useLayoutEffect
    local v1 = {u3.requestOverlay}

    useLayoutEffect(
        function() -- Line: 11; upvalues: u3 (val)
            u3.requestOverlay()
        end,
        v1
    )

    return u3.instance
end