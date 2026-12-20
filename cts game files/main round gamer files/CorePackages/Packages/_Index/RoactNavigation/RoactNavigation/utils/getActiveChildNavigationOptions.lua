-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.getActiveChildNavigationOptions
-- Decompile time: 0.37 ms

return function(a1, a2) -- Line: 4
    local state = a1.state
    return a1.router.getScreenOptions(a1.getChildNavigation(state.routes[state.index].key), a2)
end