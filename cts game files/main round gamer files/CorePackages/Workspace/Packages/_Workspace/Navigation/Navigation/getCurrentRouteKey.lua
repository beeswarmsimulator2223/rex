-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getCurrentRouteKey
-- Decompile time: 0.41 ms

require(script.Parent.types)

local getCurrentRouteState = require(script.Parent.getCurrentRouteState)

return function(a1) -- Line: 7; upvalues: getCurrentRouteState (val)
    local v1 = getCurrentRouteState(a1)

    if v1 then
        return v1.key
    end

    return nil
end