-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Utils.getAppNavRootName
-- Decompile time: 0.85 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent

require(Parent_2.Navigation)

local getPageNameFromRoute = require(Parent_3.getPageNameFromRoute)

return function(a1) -- Line: 11; upvalues: getPageNameFromRoute (val)
    if a1 and a1.routes and a1.routes[1] then
        return getPageNameFromRoute(a1.routes[1])
    end

    return nil
end