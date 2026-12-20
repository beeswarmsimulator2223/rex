-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.createConfigGetter
-- Decompile time: 2.31 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Object = (require(Parent_2.LuauPolyfill)).Object
local getScreenForRouteName = require(Parent_3.getScreenForRouteName)
local validateScreenOptions = require(Parent_3.validateScreenOptions)
local invariant = require(Parent.utils.invariant)

local function applyConfig(a1, a2, a3) -- Line: 13; upvalues: Object (val)
    local v1 = a2 or {}
    local v2 = type(a1)

    if v2 == "function" then
        return Object.assign(
            {},
            v1,
            a1(
                Object.assign(
                    table.clone(a3),
                    {navigationOptions = v1}
                )
            )
        )
    end

    if v2 == "table" then
        return Object.assign(table.clone(v1), a1)
    end

    return v1
end

return function(a1, a2)
    -- Line: 32
    -- upvalues: invariant (val), getScreenForRouteName (val), applyConfig (val), validateScreenOptions (val)
    return function(a1_2, a2_2)
        -- Line: 33
        -- upvalues: invariant (upval), getScreenForRouteName (upval), a1 (val), applyConfig (upval), a2 (val)
        -- upvalues: validateScreenOptions (upval)
        local state = a1_2.state
        invariant(type(state.routeName) == "string", "Cannot get config because the route does not have a routeName.")

        local v1 = getScreenForRouteName(a1, state.routeName)
        local v2 = a1[state.routeName]
        local navigationOptions = nil

        if v2 ~= v1 then
            navigationOptions = v2.navigationOptions
        end

        local navigationOptions_2 = if type(v1) ~= "table" then {} else v1.navigationOptions
        local v3 = {navigation = a1_2, screenProps = a2_2 or {}}
        local v4 = applyConfig(
            a2,
            {},
            v3
        )
        v4 = applyConfig(navigationOptions_2, v4, v3)
        v4 = applyConfig(navigationOptions, v4, v3)

        validateScreenOptions(v4, state)

        return v4
    end
end