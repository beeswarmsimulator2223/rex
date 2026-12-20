-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useSignal
-- Decompile time: 1.51 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

return function(a1, a2) -- Line: 15; upvalues: React (val); types: a2: function
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 16; upvalues: a1 (val), a2 (val)
            if not a1 then
                return
            end

            assert(a1 ~= nil, "signal is not nil")

            local u12 = a1:connect(a2)

            return function() -- Line: 23; upvalues: u12 (val)
                u12:disconnect()
            end
        end,
        v1
    )
end