-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useExternalEvent
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
require(Parent.ReactUtils)

local React = require(Parent.React)

return function(a1, a2) -- Line: 11; upvalues: React (val); types: a1: userdata?, a2: function
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 12; upvalues: a1 (val), a2 (val)
            if a1 == nil then
                return nil
            end

            local u6 = a1:Connect(a2)

            return function() -- Line: 18; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v1
    )
end