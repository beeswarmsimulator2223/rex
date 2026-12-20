-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.PendingFriendRequestAction
-- Decompile time: 2.09 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.PendingFriendRequest] = function(a1)
    -- Line: 13
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val)
    local v1 = {
        isDisabled = true,
        variant = ButtonVariant.Subtle,
        text = a1.localized[Enums.ProfileActions.PendingFriendRequest],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function() -- Line: 18
    end

    v1.onActivated = v2

    return v1
end

return v1