-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Utils.getPageNameFromRoute
-- Decompile time: 1.28 ms

local Parent = script.Parent.Parent.Parent
require(Parent.Navigation)

local NavigationRodux = require(Parent.NavigationRodux)
local FFlagAppIaHomeSubTab = (require(Parent.SharedFlags)).FFlagAppIaHomeSubTab
local u14 = {[NavigationRodux.Constants.TempRnSwitchNavigatorName] = true}

if FFlagAppIaHomeSubTab then
    u14[NavigationRodux.Constants.HomeContainerName] = true
end

return function(a1) -- Line: 20; upvalues: u14 (val)
    if not a1 then
        return nil
    end

    local v1 = a1

    while u14[v1.routeName] do
        if not v1.routes or not v1.index then
            break
        end

        v1 = v1.routes[v1.index]
    end

    return v1.routeName
end