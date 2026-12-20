-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getCurrentRouteState
-- Decompile time: 0.59 ms

require(script.Parent.types)

local getCurrentNavigationState = require(script.Parent.getCurrentNavigationState)

return function(a1) -- Line: 8; upvalues: getCurrentNavigationState (val)
    if not a1 or not a1.state then
        return nil
    end

    return (getCurrentNavigationState(a1.state))
end