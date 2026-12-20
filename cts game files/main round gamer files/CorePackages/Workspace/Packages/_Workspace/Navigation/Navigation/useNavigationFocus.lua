-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.useNavigationFocus
-- Decompile time: 2.04 ms

local Parent = script:FindFirstAncestor("Navigation").Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useNavigation = require(script.Parent.useNavigation)

return function() -- Line: 13; upvalues: useNavigation (val), React (val), RoactNavigation (val)
    local u1 = useNavigation()
    local v1, u7 = React.useState(u1.isFocused())

    React.useEffect(
        function() -- Line: 18; upvalues: u1 (val), RoactNavigation (upval), u7 (val)
            local u6 = u1.addListener(
                RoactNavigation.Events.WillFocus,
                function() -- Line: 19; upvalues: u7 (upval)
                    u7(true)
                end
            )
            local u13 = u1.addListener(
                RoactNavigation.Events.WillBlur,
                function() -- Line: 22; upvalues: u7 (upval)
                    u7(false)
                end
            )

            u7(u1.isFocused())

            return function() -- Line: 27; upvalues: u6 (val), u13 (val)
                u6.remove()
                u13.remove()
            end
        end,
        {}
    )

    return v1
end