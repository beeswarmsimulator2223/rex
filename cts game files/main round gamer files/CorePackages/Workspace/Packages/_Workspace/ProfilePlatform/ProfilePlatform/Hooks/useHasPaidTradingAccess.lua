-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useHasPaidTradingAccess
-- Decompile time: 2.96 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useIsRobloxSubscriber = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local FFlagEnableBlackbirdCheck = (require(Parent.SharedFlags)).FFlagEnableBlackbirdCheck
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)

return function(a1)
    -- Line: 15
    -- upvalues: useIsRobloxSubscriber (val), useSelector (val), useProfileWrapperContext (val)
    -- upvalues: useProfileJsonComponent (val), Enums (val), FFlagEnableBlackbirdCheck (val)
    -- types: a1: string?
    local v1 = useIsRobloxSubscriber(a1)
    local v2 = useSelector(function(a1_2) -- Line: 17; upvalues: a1 (val)
        if not a1 then
            return false
        end

        local Users = a1_2.Users
        local v1 = Users and Users[a1]

        if v1 then
            return v1.membership == Enum.MembershipType.Premium
        end

        return false
    end)
    local v3 = useProfileWrapperContext()
    local v4 = useProfileJsonComponent(Enums.Components.UserProfileHeader)
    local v5 = false

    if (tostring(v3.profileId)) == tostring(a1) then
        v5 = v4.isPremium == true
    end

    return v2 or v5 or FFlagEnableBlackbirdCheck and v1
end