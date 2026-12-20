-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.validateRouteConfigArray
-- Decompile time: 1.38 ms

local invariant = require(script.Parent.Parent.utils.invariant)
local isValidScreenComponent = require(script.Parent.Parent.utils.isValidScreenComponent)

return function(a1) -- Line: 20; upvalues: invariant (val), isValidScreenComponent (val)
    local v1, v2, v3, v4, v5, v6
    invariant(type(a1) == "table", "routeConfigs must be an array table")

    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in a1, v7, v8 do
        v1 = type(i)
        invariant(type(i) == "number", ("routeConfigs must be an array table (found non-number key %q of type %q)"):format(i, v1))

        v3, v4 = next(j)
        invariant(next(j, v3) == nil, ("only one route must be defined in each entry (found multiple at index %d)"):format(i))

        v5 = true

        if type(v4) ~= "table" then
            v5 = false
        end

        v6 = if not v5 then {} else v4
        v2 = isValidScreenComponent(v5 and v4.screen or v4)

        if not v2 then
            v2 = false

            if type(v6.getScreen) == "function" then
                v2 = isValidScreenComponent(v6.getScreen())
            end
        end

        invariant(v2, "The component for route '%s' must be a Roact Function/Stateful component or table with 'getScreen'.getScreen function must return Roact Function/Stateful component.", v3)

        v2 = true

        if v6.screen ~= nil then
            v2 = v6.getScreen == nil
        end

        invariant(v2, "Route '%s' should provide 'screen' or 'getScreen', but not both.", v3)
    end

    invariant(#v9 > 0, "Please specify at least one route when configuring a navigator.")

    return v9
end