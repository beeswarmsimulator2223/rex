-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Contexts.useProfileWrapperContext
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local ProfileWrapperContext = require(script.Parent.ProfileWrapperContext)
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val), ProfileWrapperContext (val)
    return React.useContext(ProfileWrapperContext)
end