-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.RoactRodux.useDispatch
-- Decompile time: 1.74 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)
local useStore = require(script.Parent.useStore)

return function() -- Line: 10; upvalues: useStore (val), React (val)
    local u1 = useStore()
    return (React.useCallback(
        function(...) -- Line: 13; upvalues: u1 (val)
            return u1:dispatch(...)
        end,
        {u1}
    ))
end