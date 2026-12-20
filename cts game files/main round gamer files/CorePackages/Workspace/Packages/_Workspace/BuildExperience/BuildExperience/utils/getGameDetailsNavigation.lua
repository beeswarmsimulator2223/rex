-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getGameDetailsNavigation
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.Navigation)

return function(a1) -- Line: 13
    if typeof(a1.clearAppScreens) == "function" then
        return a1
    end

    local v1 = table.clone(a1)

    function v1.clearAppScreens(a1_2) -- Line: 19; upvalues: a1 (val); types: a1_2: table
        a1.dispatch({type = "ClearAppScreensAction", routeNames = a1_2})
    end

    return v1
end