-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useGenerateImpressionsTag
-- Decompile time: 3.11 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Common.Enums)

local React = require(Parent.React)
local HttpService = game:GetService("HttpService")

return function(a1) -- Line: 10; upvalues: React (val), HttpService (val)
    return React.useMemo(
        function() -- Line: 11; upvalues: a1 (val), HttpService (upval)
            return (("ProfilePlatform_$%*_$%*"):format(a1, (HttpService:GenerateGUID())))
        end,
        {a1}
    )
end