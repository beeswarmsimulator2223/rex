-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Navigation.Navigators.createPageGroupRoute
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
require(Parent.React)

local createPagesNavigator = require(script.Parent.createPagesNavigator)

return function(a1, a2, a3) -- Line: 18; upvalues: createPagesNavigator (val); types: a1: string, a3: table
    local v1 = {}
    v1[a1] = {screen = createPagesNavigator(a2, a3)}

    return v1
end