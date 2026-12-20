-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local React = require(Parent.React)
local ProfileScrollContext = require(script.Parent.ProfileScrollContext)

return function() -- Line: 7; upvalues: React (val), ProfileScrollContext (val)
    return React.useContext(ProfileScrollContext)
end