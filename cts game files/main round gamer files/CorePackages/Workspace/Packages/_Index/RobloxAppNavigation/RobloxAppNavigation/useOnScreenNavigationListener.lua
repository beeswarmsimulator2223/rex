-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.useOnScreenNavigationListener
-- Decompile time: 1.23 ms

local Parent = (script:FindFirstAncestor("RobloxAppNavigation")).Parent
local React = require(Parent.React)
local useIsRouteOnScreen = require(script.Parent.useIsRouteOnScreen)

return function(a1, a2)
    -- Line: 8
    -- upvalues: useIsRouteOnScreen (val), React (val)
    -- types: a1: function?, a2: function?
    local u3 = useIsRouteOnScreen()
    local u7 = React.useRef(u3)
    local v1 = {a1, a2, u3}

    React.useEffect(
        function() -- Line: 11; upvalues: u3 (val), u7 (val), a1 (val), a2 (val)
            if u3 == u7.current then
                return
            end

            u7.current = u3

            if not u3 then
                if a2 ~= nil then
                    a2()
                end

                return
            end

            if a1 == nil then
                return
            end

            a1()
        end,
        v1
    )
end