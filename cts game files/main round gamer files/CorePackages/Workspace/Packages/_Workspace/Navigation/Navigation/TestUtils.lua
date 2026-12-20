-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.TestUtils
-- Decompile time: 2.48 ms

require(script.Parent.types)

local function createMockRouteState(a1, a2, a3, a4) -- Line: 8; types: a1: string, a3: table?, a4: boolean?
    local v1 = {key = a1, routeName = a1, params = a2, isTransitioning = a4}

    if a3 ~= nil then
        v1.routes = a3
        v1.index = #a3
    end

    return v1
end

return {
    createMockStackState = function(a1, a2) -- Line: 27; types: a1: string, a2: table
        local v1 = {isTransitioning = false, key = a1, routeName = a1}

        if a2 ~= nil then
            v1.routes = a2
            v1.index = #a2
        end

        return v1
    end,
    createMockSwitchState = function(a1, a2) -- Line: 31; types: a1: string, a2: table
        local v1 = {key = a1, routeName = a1}

        if a2 ~= nil then
            v1.routes = a2
            v1.index = #a2
        end

        return v1
    end,
    createMockScreenState = function(a1, a2) -- Line: 35; types: a1: string
        return {key = a1, routeName = a1, params = a2}
    end,
    createMockNavigationObject = function(a1) -- Line: 39
        return {
            state = a1,
            dispatch = function() -- Line: 42
                return true
            end,
            getParam = function(...) -- Line: 45
            end,
            addListener = function(a1, a2) -- Line: 48
                return {
                    remove = function() -- Line: 49
                    end,
                }
            end,
            isFocused = function() -- Line: 51
            end,
            getChildNavigation = function(a1) -- Line: 52
                return nil
            end,
            router = {
                getScreenOptions = function(a1, a2) -- Line: 56
                    return {}
                end,
                getStateForAction = function(a1, a2) -- Line: 59
                    return a2
                end,
                getComponentForRouteName = function(a1) -- Line: 62
                    return function() -- Line: 63
                        return nil
                    end
                end,
                getActionCreators = function() -- Line: 67
                    return {}
                end,
                childRouters = {},
            },
            _dangerouslyGetParent = function() -- Line: 72
                return nil
            end,
        }
    end,
}