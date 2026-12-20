-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.GroupForumsDiscovery.GroupForumsDiscoveryContainer
-- Decompile time: 1.32 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local GroupPeekSduiSection = require(ProfilePlatform.Components.GroupPeekSduiSection)

return React.memo(function(a1)
    -- Line: 15
    -- upvalues: React (val), GroupPeekSduiSection (val), Enums (val)
    -- types: a1: table
    return React.createElement(
        GroupPeekSduiSection,
        {
            layoutOrder = a1.layoutOrder,
            section = Enums.Components.GroupForumsDiscovery,
        }
    )
end)