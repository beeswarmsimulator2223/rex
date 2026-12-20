-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.getChildRouter
-- Decompile time: 1.40 ms

local invariant = require(script.Parent.utils.invariant)
return function(a1, a2) -- Line: 4; upvalues: invariant (val)
    if a1.childRouters and a1.childRouters[a2] then
        return a1.childRouters[a2]
    end

    invariant(type(a1.getComponentForRouteName) == "function", "router.getComponentForRouteName must be a function if no child routers are specified")

    local v1 = a1.getComponentForRouteName(a2)

    if type(v1) == "table" then
        return v1.router
    end

    return nil
end