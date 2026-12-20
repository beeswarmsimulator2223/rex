-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.validateRouteConfigMap
-- Decompile time: 2.42 ms

local Parent = script.Parent.Parent
local invariant = require(Parent.utils.invariant)
local isValidScreenComponent = require(Parent.utils.isValidScreenComponent)

local function getScreenComponent(a1) -- Line: 6
    if not a1 then
        return nil
    end

    if type(a1) == "table" and a1.screen then
        return a1.screen
    end

    return a1
end

return function(a1) -- Line: 36; upvalues: invariant (val), isValidScreenComponent (val)
    local screen, v1, v2
    invariant(next(a1) ~= nil, "Please specify at least one route when configuring a navigator.")

    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        screen = if j then
            if type(j) ~= "table" then j else if not j.screen then j else j.screen
        else
            nil
        v1 = type(j) == "table"
        v2 = isValidScreenComponent(screen) or v1 and type(j.getScreen) == "function"

        invariant(v2, "The component for route '%s' must be a Roact component or table with 'getScreen'. For example:\n\nlocal MyScreen = require(script.Parent.MyScreen)\n...\n%s = MyScreen,\n}\n\nYou can also use a navigator:\n\nlocal MyNavigator = require(script.Parent.MyNavigator)\n...\n%s = MyNavigator,\n}", i, i, i)

        if v1 then
            v2 = true

            if j.screen ~= nil then
                v2 = j.getScreen == nil
            end

            invariant(v2, "Route '%s' should declare a screen or a getScreen, not both.", i)
        end
    end

    return a1
end