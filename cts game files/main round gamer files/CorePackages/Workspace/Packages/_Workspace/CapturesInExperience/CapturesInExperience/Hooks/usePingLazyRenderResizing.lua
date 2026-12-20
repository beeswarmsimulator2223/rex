-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.usePingLazyRenderResizing
-- Decompile time: 0.98 ms

local Parent = script.Parent.Parent.Parent
local useEffect = require(Parent.React).useEffect

function usePingLazyRenderResizing(a1, a2) -- Line: 6; upvalues: useEffect (val)
    local v1 = {a2}
    useEffect(
        function() -- Line: 7; upvalues: a1 (val)
            if a1.current then
                local AbsoluteSize = a1.current.AbsoluteSize
            end
        end,
        v1
    )
end

return usePingLazyRenderResizing