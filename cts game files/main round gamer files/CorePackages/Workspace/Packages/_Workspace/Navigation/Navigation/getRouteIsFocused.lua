-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getRouteIsFocused
-- Decompile time: 1.49 ms

local Navigation = script:FindFirstAncestor("Navigation")
local Parent = Navigation.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local getFocusedRoutes = require(Navigation.getFocusedRoutes)

require(script.Parent.types)

return function(a1, a2) -- Line: 12; upvalues: Array (val), getFocusedRoutes (val); types: a2: string
    return Array.find(
        getFocusedRoutes(a1),
        function(a1) -- Line: 13; upvalues: a2 (val)
            return a1.routeName == a2
        end
    )
        ~= nil
end