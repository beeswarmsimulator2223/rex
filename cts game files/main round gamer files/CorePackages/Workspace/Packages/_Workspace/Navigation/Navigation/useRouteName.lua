-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.useRouteName
-- Decompile time: 0.94 ms

local Parent = (script:FindFirstAncestor("Navigation")).Parent
local FFlagOptionalNavigation = require(Parent.SharedFlags).FFlagOptionalNavigation
local useNavigation = require(script.Parent.useNavigation)

return function() -- Line: 13; upvalues: useNavigation (val), FFlagOptionalNavigation (val)
    local v1 = useNavigation()

    if FFlagOptionalNavigation and v1 == nil then
        return nil
    end

    return v1.state.routeName
end