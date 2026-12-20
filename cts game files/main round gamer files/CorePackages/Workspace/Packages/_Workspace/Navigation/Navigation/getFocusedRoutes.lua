-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getFocusedRoutes
-- Decompile time: 1.79 ms

local getFocusedRoutes
local Navigation = script:FindFirstAncestor("Navigation")

require(script.Parent.types)

local Parent = Navigation.Parent
local Array = require(Parent.LuauPolyfill).Array

function getFocusedRoutes(a1) -- Line: 10; upvalues: Array (val), getFocusedRoutes (val)
    local v1 = {}

    if a1 == nil then
        return v1
    end

    if a1.key or a1.routeName then
        table.insert(v1, a1)
    end

    local routes = a1.routes and a1.index ~= nil

    if routes then
        v1 = Array.concat(v1, getFocusedRoutes(a1.routes[a1.index]))
    end

    return v1
end

return getFocusedRoutes