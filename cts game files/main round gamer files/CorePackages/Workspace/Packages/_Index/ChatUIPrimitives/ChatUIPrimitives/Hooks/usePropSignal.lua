-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.usePropSignal
-- Decompile time: 0.86 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)

require(Parent.Signals)

local useStableSignal = require(script.Parent.useStableSignal)

return function(a1) -- Line: 25; upvalues: useStableSignal (val), React (val)
    local u3, u4 = useStableSignal(a1)
    local v1 = {a1, u3, u4}

    React.useEffect(
        function() -- Line: 27; upvalues: u3 (val), a1 (val), u4 (val)
            if (u3(false)) ~= a1 then
                u4(a1)
            end
        end,
        v1
    )

    return u3
end