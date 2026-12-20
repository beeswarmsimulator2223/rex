-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useDidUpdate
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val); types: a1: function?
    local u4 = React.useRef(false)
    local u8 = React.useRef(false)

    React.useEffect(function() -- Line: 14; upvalues: u4 (val), u8 (val), a1 (val)
        if not u4.current then
            u4.current = true
            return
        end

        if not u8.current then
            u8.current = true
        end

        if a1 then
            a1()
        end
    end)

    return u8
end