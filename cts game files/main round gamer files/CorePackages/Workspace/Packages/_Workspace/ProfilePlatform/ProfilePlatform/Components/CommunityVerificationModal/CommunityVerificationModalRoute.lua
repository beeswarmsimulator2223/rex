-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CommunityVerificationModal.CommunityVerificationModalRoute
-- Decompile time: 1.57 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local React = require(Parent.React)
local CommunityVerificationModal = require(script.Parent.CommunityVerificationModal)
local useCommunityVerificationModalRouteViewModel = require(script.Parent.useCommunityVerificationModalRouteViewModel)

return function()
    -- Line: 8
    -- upvalues: useCommunityVerificationModalRouteViewModel (val), React (val), CommunityVerificationModal (val)
    return React.createElement(CommunityVerificationModal, (useCommunityVerificationModalRouteViewModel()))
end