-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarWorkshopPolicyProvider
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local AvatarPolicies_3 = (require(Parent.AvatarPolicies)).AvatarPolicies
local React = require(Parent.React)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy
local u18 = {AppFeaturePolicies, AvatarPolicies_3}

return function(a1) -- Line: 22; upvalues: React (val), RoactAppPolicy (val), u18 (val); types: a1: table
    return React.createElement(
        RoactAppPolicy.Provider,
        {policy = u18},
        a1.children
    )
end