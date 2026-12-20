-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useRoactService
-- Decompile time: 0.84 ms

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local React = require(Parent.React)
local RoactServicesContext = (require(Parent.RoactServices)).RoactServicesContext

return function(a1) -- Line: 23; upvalues: React (val), RoactServicesContext (val)
    return (a1.get((React.useContext(RoactServicesContext))))
end