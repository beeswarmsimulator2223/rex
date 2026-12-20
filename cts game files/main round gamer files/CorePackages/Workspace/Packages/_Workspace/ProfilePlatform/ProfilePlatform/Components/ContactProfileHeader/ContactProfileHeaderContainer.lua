-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ContactProfileHeader.ContactProfileHeaderContainer
-- Decompile time: 2.78 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local ContactProfileHeader = require(ProfilePlatform.Components.ContactProfileHeader.ContactProfileHeader)

return function(a1)
    -- Line: 18
    -- upvalues: useProfileJsonComponent (val), Enums (val), React (val), ContactProfileHeader (val)
    -- types: a1: table
    local v1 = useProfileJsonComponent(Enums.Components.ContactProfileHeader)
    return React.createElement(
        ContactProfileHeader,
        {
            layoutOrder = a1.layoutOrder,
            contactName = v1.contactName,
            avatarThumbnailUrl = v1.avatarThumbnailUrl,
        }
    )
end