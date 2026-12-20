-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useGetAndSetRef
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 5; upvalues: React (val)
    local u4 = React.useRef(a1)
    return (React.useCallback(
        function() -- Line: 7; upvalues: u4 (val)
            return u4.current
        end,
        {}
    )),
        (React.useCallback(
            function(a1) -- Line: 10; upvalues: u4 (val)
                if typeof(a1) == "function" then
                    u4.current = a1(u4.current)
                    return
                end

                u4.current = a1
            end,
            {}
        ))
end