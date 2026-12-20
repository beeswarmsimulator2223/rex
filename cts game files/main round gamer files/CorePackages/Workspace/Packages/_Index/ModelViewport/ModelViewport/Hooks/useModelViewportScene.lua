-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.Hooks.useModelViewportScene
-- Decompile time: 1.17 ms

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local Parent = ModelViewport.Parent
local React = require(Parent.React)

require(ModelViewport.Types)

return function() -- Line: 10; upvalues: React (val)
    local u3 = React.useRef(nil)
    local u7 = React.useRef(nil)
    local u11 = React.useRef(nil)
    local u15 = React.useRef(nil)

    return React.useMemo(
        function() -- Line: 16; upvalues: u3 (val), u7 (val), u11 (val), u15 (val)
            return {viewportFrame = u3, worldModel = u7, camera = u11, onSceneChanged = u15}
        end,
        {u3, u7, u11, u15}
    )
end