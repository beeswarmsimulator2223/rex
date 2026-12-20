-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useCurrentCamera
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("RobloxAppHooks")).Parent
local useProperty = require(Parent.GuiObjectUtils).useProperty

return function() -- Line: 5; upvalues: useProperty (val)
    return useProperty(workspace, "CurrentCamera")
end