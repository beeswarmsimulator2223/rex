-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.inspectRouteEntry
-- Decompile time: 0.68 ms

require(script.Parent.types)

local __DEV__ = _G.__DEV__

return function(a1) -- Line: 5; upvalues: __DEV__ (val)
    local v1, v2 = next(a1)

    if __DEV__ then
        assert(v1 and v2, "route entry should contain exactly one route config")
    end

    return v1, v2
end