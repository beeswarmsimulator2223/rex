-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.useNavigation
-- Decompile time: 0.52 ms

local Parent_3 = script.Parent.Parent.Parent
local React = require(Parent_3.React)
local NavigationContext = require(script.Parent.NavigationContext)

return function() -- Line: 8; upvalues: React (val), NavigationContext (val)
    return React.useContext(NavigationContext)
end