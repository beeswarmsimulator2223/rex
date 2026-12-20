-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.Hooks.useAvatarViewportScene
-- Decompile time: 0.56 ms

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Parent = AvatarViewport.Parent
local React = require(Parent.React)

require(AvatarViewport.Types)

return function() -- Line: 10; upvalues: React (val)
    local u3 = React.useRef(nil)
    local u7 = React.useRef(nil)
    local u11 = React.useRef(nil)

    return React.useMemo(
        function() -- Line: 15; upvalues: u3 (val), u7 (val), u11 (val)
            return {viewportFrame = u3, worldModel = u7, camera = u11}
        end,
        {u3, u7, u11}
    )
end