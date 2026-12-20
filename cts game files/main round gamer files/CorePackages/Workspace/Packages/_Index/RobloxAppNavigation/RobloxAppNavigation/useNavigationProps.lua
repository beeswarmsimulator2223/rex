-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.useNavigationProps
-- Decompile time: 1.17 ms

local Parent = (script:FindFirstAncestor("RobloxAppNavigation")).Parent
local useNavigation = require(Parent.Navigation).useNavigation

require(script.Parent.types)

return function(a1) -- Line: 8; upvalues: useNavigation (val)
    local v1 = useNavigation()
    return a1(
        v1.getParam("detail"),
        v1.getParam(
            "extraProps",
            {}
        ),
        v1
    )
end