-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getRootNavigation
-- Decompile time: 0.83 ms

local getRootNavigation
require(script.Parent.types)

function getRootNavigation(a1) -- Line: 4; upvalues: getRootNavigation (val)
    local v1 = a1._dangerouslyGetParent()

    if v1 then
        return (getRootNavigation(v1))
    end

    return a1
end

return getRootNavigation