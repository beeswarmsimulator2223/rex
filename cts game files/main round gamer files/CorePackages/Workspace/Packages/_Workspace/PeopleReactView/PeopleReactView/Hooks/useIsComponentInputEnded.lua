-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useIsComponentInputEnded
-- Decompile time: 1.40 ms

local Parent = (script:FindFirstAncestor("PeopleReactView")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val); types: a1: table
    local v1, u5 = React.useState(false)
    React.useEffect(
        function() -- Line: 13; upvalues: a1 (val), u5 (val)
            local u11 = nil
            local u19 = nil

            if a1.current then
                u11 = a1.current.InputBegan:Connect(function() -- Line: 18; upvalues: u5 (upval)
                    u5(false)
                end)
                u19 = a1.current.InputEnded:Connect(function() -- Line: 21; upvalues: u5 (upval)
                    u5(true)
                end)
            end

            return function() -- Line: 26; upvalues: u11 (ref), u19 (ref)
                if u11 then
                    u11:Disconnect()
                end

                if u19 then
                    u19:Disconnect()
                end
            end
        end,
        {}
    )

    return v1
end