-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getActiveChildNavigationOptionsRecursively
-- Decompile time: 1.27 ms

require(script.Parent.types)
return function(a1, a2) -- Line: 6
    local v1
    local state = a1.state
    local router = a1.router
    local getChildNavigation = a1.getChildNavigation
    local routes = state.routes
    local v2 = nil

    while routes do
        v1 = getChildNavigation(routes[state.index].key)
        v2 = router.getScreenOptions(v1, a2)

        if not v1 then
            break
        end

        getChildNavigation = v1.getChildNavigation
        routes = v1.state.routes
        router = v1.router
    end

    return v2
end