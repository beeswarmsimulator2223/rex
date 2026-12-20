-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getCurrentNavigationState
-- Decompile time: 0.69 ms

local getCurrentNavigationState
require(script.Parent.types)

function getCurrentNavigationState(a1) -- Line: 7; upvalues: getCurrentNavigationState (val)
    if a1.routes and a1.index then
        return getCurrentNavigationState(a1.routes[a1.index])
    end

    return a1
end

return getCurrentNavigationState