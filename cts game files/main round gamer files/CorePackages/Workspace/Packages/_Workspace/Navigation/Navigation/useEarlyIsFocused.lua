-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.useEarlyIsFocused
-- Decompile time: 1.88 ms

local Parent = script:FindFirstAncestor("Navigation").Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useNavigation = require(script.Parent.useNavigation)

return function() -- Line: 15; upvalues: useNavigation (val), React (val), RoactNavigation (val)
    local u1 = useNavigation()
    local v1, u7 = React.useState(u1.isFocused())
    local v2 = {u1}

    React.useEffect(
        function() -- Line: 20; upvalues: u7 (val), u1 (val), RoactNavigation (upval)
            u7(u1.isFocused())

            local u11 = u1.addListener(
                RoactNavigation.Events.WillFocus,
                function() -- Line: 24; upvalues: u7 (upval)
                    u7(true)
                end
            )
            local u18 = u1.addListener(
                RoactNavigation.Events.WillBlur,
                function() -- Line: 28; upvalues: u7 (upval)
                    u7(false)
                end
            )

            return function() -- Line: 32; upvalues: u11 (val), u18 (val)
                u11.remove()
                u18.remove()
            end
        end,
        v2
    )

    return v1
end