-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useMapDispatch
-- Decompile time: 13.39 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local React = require(Parent.React)

return function(a1) -- Line: 7; upvalues: useDispatch (val), React (val)
    local u2 = useDispatch()
    return React.useMemo(
        function() -- Line: 10; upvalues: a1 (val), u2 (val)
            return a1(u2)
        end,
        {u2, a1}
    )
end