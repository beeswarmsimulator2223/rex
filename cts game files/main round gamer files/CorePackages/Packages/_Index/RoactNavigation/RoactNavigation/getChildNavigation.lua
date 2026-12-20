-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.getChildNavigation
-- Decompile time: 8.16 ms

local getChildNavigation
local Parent_2 = script.Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local getEventManager = require(script.Parent.getEventManager)
local getChildRouter = require(script.Parent.getChildRouter)
local getNavigationActionCreators = require(script.Parent.routers.getNavigationActionCreators)
local getChildrenNavigationCache = require(script.Parent.getChildrenNavigationCache)

local function createParamGetter(a1) -- Line: 12
    return function(a1_2, a2) -- Line: 13; upvalues: a1 (val)
        local params = a1.params

        if params and params[a1_2] ~= nil then
            return params[a1_2]
        end

        return a2
    end
end

function getChildNavigation(a1, a2, a3)
    -- Line: 24
    -- upvalues: getChildrenNavigationCache (val), Array (val), getChildRouter (val), Object (val)
    -- upvalues: getNavigationActionCreators (val), getChildNavigation (val), getEventManager (val)
    local v1 = getChildrenNavigationCache(a1)
    local v2 = Array.findIndex(
        a1.state.routes,
        function(a1) -- Line: 27; upvalues: a2 (val)
            return a1.key == a2
        end
    )

    if v2 < 1 then
        return nil
    end

    local u16 = a1.state.routes[v2]
    local v3 = v1[a2]

    if v3 and v3.state == u16 then
        return v3
    end

    local v4 = getChildRouter(a1.router, u16.routeName)
    local v5 = nil

    if u16.routes and type(u16.index) == "number" then
        v5 = u16.routes[u16.index]
    end

    local v6 = v4 and v4.getActionCreators(v5, u16.key) or {}
    local assign = Object.assign
    local v7 = if not a1.actions then {} else table.clone(a1.actions)
    local v8 = v6 or {}
    local v9 = getNavigationActionCreators(u16) or {}
    local v10 = assign(
        v7,
        a1.router.getActionCreators(u16, a1.state.key) or {},
        v8,
        v9
    )
    v7 = {}

    for i, j in v10 do
        v7[i] = function(...) -- Line: 66; upvalues: j (val), a1 (val)
            return a1.dispatch((j(...)))
        end
    end

    local u111 = true
    v8 = a3()

    if v8 then
        u111 = Array.indexOf(v8.state.routes, u16) == 1
    end

    if v3 and v3.isFirstRouteInParent() == u111 then
        local u117 = nil
        u117 = Object.assign(
            table.clone(v3),
            v7,
            {
                state = u16,
                router = v4,
                actions = v10,
                getParam = function(a1, a2) -- Line: 13; upvalues: u16 (val)
                    local params = u16.params

                    if params and params[a1] ~= nil then
                        return params[a1]
                    end

                    return a2
                end,
                getChildNavigation = function(a1) -- Line: 88; upvalues: getChildNavigation (upval), u117 (ref), a3 (val), a2 (val)
                    return getChildNavigation(
                        u117,
                        a1,
                        function() -- Line: 89; upvalues: a3 (upval), a2 (upval)
                            local v1 = a3()

                            if v1 then
                                return (v1.getChildNavigation(a2))
                            end

                            return nil
                        end
                    )
                end,
            }
        )
        v1[a2] = u117

        return u117
    end

    v9 = getEventManager(a2)
    local u145 = nil
    u145 = Object.assign(
        table.clone(v7),
        {
            state = u16,
            router = v4,
            actions = v10,
            getParam = function(a1, a2) -- Line: 13; upvalues: u16 (val)
                local params = u16.params

                if params and params[a1] ~= nil then
                    return params[a1]
                end

                return a2
            end,
            getChildNavigation = function(a1) -- Line: 109; upvalues: getChildNavigation (upval), u145 (ref), a3 (val), a2 (val)
                return getChildNavigation(
                    u145,
                    a1,
                    function() -- Line: 110; upvalues: a3 (upval), a2 (upval)
                        local v1 = a3()

                        if v1 then
                            return (v1.getChildNavigation(a2))
                        end

                        return nil
                    end
                )
            end,
            isFocused = function() -- Line: 115; upvalues: a3 (val), a2 (val)
                local v1 = a3()

                if not v1 or not v1.isFocused() then
                    return false
                end

                local state = v1.state

                if state.routes[state.index].key == a2 then
                    return true
                end

                return false
            end,
            isFirstRouteInParent = function() -- Line: 135; upvalues: u111 (ref)
                return u111
            end,
            dispatch = a1.dispatch,
            getScreenProps = a1.getScreenProps,
            _dangerouslyGetParent = a3,
            addListener = v9.addListener,
            emit = v9.emit,
        }
    )
    v1[a2] = u145

    return u145
end

return getChildNavigation