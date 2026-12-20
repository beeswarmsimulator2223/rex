-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.getNavigation
-- Decompile time: 2.58 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Object = (require(Parent.LuauPolyfill)).Object
local Events = require(Parent_2.Events)
local getNavigationActionCreators = require(Parent_2.routers.getNavigationActionCreators)
local getChildNavigation = require(Parent_2.getChildNavigation)
local getChildrenNavigationCache = require(Parent_2.getChildrenNavigationCache)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 13
    -- upvalues: getChildrenNavigationCache (val), getChildNavigation (val), Events (val), Object (val)
    -- upvalues: getNavigationActionCreators (val)
    local v1 = a1.getActionCreators(a2, nil)
    local u10 = {
        actions = v1,
        router = a1,
        state = a2,
        dispatch = a3,
        getScreenProps = a5,
    }

    function u10._dangerouslyGetParent() -- Line: 24
        return nil
    end

    function u10.isFirstRouteInParent() -- Line: 27
        return true
    end

    u10._childrenNavigation = getChildrenNavigationCache(a6())

    function u10.getChildNavigation(a1) -- Line: 33; upvalues: getChildNavigation (upval), u10 (val), a6 (val)
        return getChildNavigation(u10, a1, a6)
    end

    function u10.isFocused(a1) -- Line: 37; upvalues: a6 (val)
        local state = a6().state
        local v1 = true

        if a1 ~= nil then
            v1 = state.routes[state.index].key == a1
        end

        return v1
    end

    function u10.addListener(a1, a2) -- Line: 45; upvalues: Events (upval), a4 (val)
        if a1 ~= Events.Action then
            return {
                remove = function() -- Line: 47
                end,
            }
        end

        a4[a2] = true

        return {
            remove = function() -- Line: 51; upvalues: a4 (upval), a2 (val)
                a4[a2] = nil
            end,
        }
    end

    local u26 = Object.assign(getNavigationActionCreators(u10.state), v1)

    for i, j in u26 do
        u10[i] = function(...) -- Line: 61; upvalues: u10 (val), u26 (val), i (val)
            u10.dispatch(u26[i](...))
        end
    end

    return u10
end