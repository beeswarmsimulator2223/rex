-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Hooks.useProfileSharePolicy
-- Decompile time: 0.95 ms

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local ProfileSharePolicyEnum = require(ProfileShareLinks.Enums.ProfileSharePolicyEnum)

return function() -- Line: 7; upvalues: useAppPolicy (val), ProfileSharePolicyEnum (val)
    return (useAppPolicy(function(a1) -- Line: 8; upvalues: ProfileSharePolicyEnum (upval)
        local v1 = a1.getProfileShareLinkEnabled()
        local v2 = a1.getProfileCopyLinkEnabled()

        if v1 then
            return ProfileSharePolicyEnum.Share
        end

        if v2 then
            return ProfileSharePolicyEnum.Copy
        end

        return ProfileSharePolicyEnum.Disabled
    end))
end