-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.canGoBack
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("Navigation")).Parent
local Actions = (require(Parent.RoactNavigation)).Actions

require(script.Parent.types)

local getRootNavigation = require(script.Parent.getRootNavigation)

return function(a1) -- Line: 11; upvalues: getRootNavigation (val), Actions (val)
    local v1 = getRootNavigation(a1)
    local state = v1.state

    return state ~= v1.router.getStateForAction(
        Actions.back({key = false}),
        state
    )
end