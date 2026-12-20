-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.getNavigationActionCreators
-- Decompile time: 2.30 ms

local NavigationActions = require(script.Parent.Parent.NavigationActions)
local invariant = require(script.Parent.Parent.utils.invariant)

return function(a1) -- Line: 4; upvalues: invariant (val), NavigationActions (val)
    return {
        goBack = function(a1_2) -- Line: 8; upvalues: a1 (val), invariant (upval), NavigationActions (upval)
            if a1_2 == nil and a1.key then
                invariant(type(a1.key) == "string", ".goBack(): key should be a string")

                a1_2 = a1.key
            end

            return NavigationActions.back({key = a1_2})
        end,
        navigate = function(a1, a2, a3) -- Line: 19; upvalues: NavigationActions (upval), invariant (upval)
            if type(a1) == "string" then
                return NavigationActions.navigate({routeName = a1, params = a2, action = a3})
            end

            invariant(type(a1) == "table", ".navigate(): navigateTo must be a string or table")
            invariant(a2 == nil, ".navigate(): params can only be provided with a string navigateTo value")
            invariant(a3 == nil, ".navigate(): child action can only be provided with a string navigateTo value")

            return NavigationActions.navigate(a1)
        end,
        setParams = function(a1_2) -- Line: 36; upvalues: invariant (upval), a1 (val), NavigationActions (upval)
            invariant(type(a1.key) == "string", ".setParams(): cannot be called by the root navigator")
            return NavigationActions.setParams({params = a1_2, key = a1.key})
        end,
    }
end