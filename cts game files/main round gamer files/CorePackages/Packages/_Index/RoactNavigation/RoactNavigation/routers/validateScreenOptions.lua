-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.validateScreenOptions
-- Decompile time: 0.51 ms

local invariant = require(script.Parent.Parent.utils.invariant)
return function(a1, a2) -- Line: 3; upvalues: invariant (val)
    invariant(type(a1.title) ~= "function", "title cannot be defined as a function in navigation options for screen '%s'", a2.routeName)
end