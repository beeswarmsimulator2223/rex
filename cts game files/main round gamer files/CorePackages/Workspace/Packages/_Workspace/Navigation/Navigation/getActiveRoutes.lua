-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getActiveRoutes
-- Decompile time: 2.34 ms

local getActiveRoutes
local Navigation = script:FindFirstAncestor("Navigation")

require(script.Parent.types)

local Parent = Navigation.Parent
local Array = require(Parent.LuauPolyfill).Array

local function isStackRoute(a1) -- Line: 15
    local v1 = false

    if a1.index ~= nil then
        v1 = false

        if a1.routes ~= nil then
            v1 = a1.isTransitioning ~= nil
        end
    end

    return v1
end

function getActiveRoutes(a1) -- Line: 29; upvalues: Array (val), getActiveRoutes (val)
    local v1 = {}

    if a1 == nil then
        return v1
    end

    if a1.key or a1.routeName then
        table.insert(v1, a1)
    end

    local routes = a1.routes and a1.index ~= nil

    if routes then
        local routes_2 = a1.routes
        local index = a1.index
        local v2 = false

        if a1.index ~= nil then
            v2 = false

            if a1.routes ~= nil then
                v2 = a1.isTransitioning ~= nil
            end
        end

        if v2 then
            v2 = index - 1

            for i = 1, v2 do
                v1 = Array.concat(v1, getActiveRoutes(routes_2[i]))
            end
        end

        v1 = Array.concat(v1, getActiveRoutes(routes_2[index]))
    end

    return v1
end

return getActiveRoutes