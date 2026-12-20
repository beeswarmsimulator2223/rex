-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.withNavigation
-- Decompile time: 2.33 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Object = (require(Parent_2.LuauPolyfill)).Object
local React = require(Parent_2.React)
local NavigationContext = require(Parent_3.NavigationContext)
local invariant = require(Parent.utils.invariant)

local function isComponent(a1) -- Line: 11
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "function" then
        v2 = v1 == "table"
    end

    return v2
end

return function(a1, a2)
    -- Line: 35
    -- upvalues: Object (val), React (val), NavigationContext (val), invariant (val)
    -- types: a2: table?
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "function" then
        v2 = v1 == "table"
    end

    assert(v2, "withNavigation must be called with a Roact component (stateful or functional)")

    local u17 = Object.assign(
        {forwardRef = true},
        a2
    )

    return function(a1_2)
        -- Line: 39
        -- upvalues: React (upval), NavigationContext (upval), invariant (upval), a1 (val), Object (upval), u17 (val)
        local navigation = a1_2.navigation
        return React.createElement(
            NavigationContext.Consumer,
            {
                render = function(a1_3)
                    -- Line: 42
                    -- upvalues: navigation (val), invariant (upval), React (upval), a1 (upval), Object (upval)
                    -- upvalues: a1_2 (val), u17 (upval)
                    local v1 = navigation or a1_3
                    invariant(v1, "withNavigation and withNavigationFocus can only be used on a view hierarchy of a navigator. The wrapped component is unable to get access to navigation from props or context.")

                    local createElement = React.createElement
                    local v2 = a1
                    local assign = Object.assign
                    local v3 = table.clone(a1_2)
                    local v4 = {navigation = v1}
                    local onRef = if not u17.forwardRef then Object.None else a1_2.onRef
                    v4.ref = onRef

                    return createElement(v2, assign(v3, v4))
                end,
            }
        )
    end
end