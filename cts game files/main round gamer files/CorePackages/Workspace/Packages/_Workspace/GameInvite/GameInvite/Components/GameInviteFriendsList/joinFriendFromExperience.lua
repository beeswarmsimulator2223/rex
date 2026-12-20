-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.joinFriendFromExperience
-- Decompile time: 1.51 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local ExperienceService_2 = require(Parent.ExperienceService)
local isSubjectToDesktopPolicies = (require(Parent.SharedFlags)).isSubjectToDesktopPolicies
local ExperienceService = ExperienceService_2.ExperienceService
local GameParams = ExperienceService_2.GameParams

return function(a1)
    -- Line: 20
    -- upvalues: GameParams (val), isSubjectToDesktopPolicies (val), ExperienceService (val)
    -- types: a1: table
    local placeId = if a1.placeId == "" then a1.rootPlaceId else a1.placeId
    local v1 = GameParams.fromParams({
        referralPage = "GameInviteFriendsList",
        userId = a1.userId,
        placeId = if placeId == "" then nil else tonumber(placeId),
    })

    if not isSubjectToDesktopPolicies() then
        game:Shutdown()
    end

    ExperienceService:LaunchExperience(v1, "GameInviteFriendsListFromInExp", nil)
end